From: "z0al" <z0al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg(zellij): include plugins when building
Date: Sun, 23 Oct 2022 14:10:52 +0000
Message-ID: <197377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197377
X-GitHub-Login: z0al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [zellij](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/zellij/default.nix) package currently uses the standard Rust building scripts (e.g. cargo build ..) but the [project itself uses](https://github.com/zellij-org/zellij/#how-do-i-start-a-development-environment) `cargo-make` build the whole workspace, including plugins.

I came across this while trying [to helplessly patch](https://www.reddit.com/r/NixOS/comments/y9qgbg/how_to_correctly_apply_a_patch_to_a_nix_package/) a string in the `default-plugins/status-bar` sub-crate. The patch was being applied but the final binary didn't pick up the plugin changes at all.

Also related https://github.com/zellij-org/zellij/issues/1742#issuecomment-1288093349

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to patch zellij in a simple flake setup
```nix
{
  description = "A very basic flake";

  outputs = { self, nixpkgs }: {

    packages.x86_64-linux.zellij = nixpkgs.legacyPackages.x86_64-linux.zellij.overrideAttrs (o: {
      patches = (o.patches or [ ]) ++ [
        ./locked-text.patch
      ];
    });

    packages.x86_64-linux.default = self.packages.x86_64-linux.zellij;
  };
}
```
3. The content of `locked-text.patch` is:
```diff
diff --git a/default-plugins/status-bar/src/second_line.rs b/default-plugins/status-bar/src/second_line.rs
index 9b654033..86fc62f3 100644
--- a/default-plugins/status-bar/src/second_line.rs
+++ b/default-plugins/status-bar/src/second_line.rs
@@ -95,7 +95,7 @@ fn first_word_shortcut(
 }

 fn locked_interface_indication(palette: Palette) -> LinePart {
-    let locked_text = " -- INTERFACE LOCKED -- ";
+    let locked_text = " 🔒 ";
     let locked_text_len = locked_text.chars().count();
     let text_color = palette_match!(match palette.theme_hue {
         ThemeHue::Dark => palette.white,
@@ -512,7 +512,7 @@ pub fn locked_fullscreen_panes_to_hide(palette: &Palette, panes_to_hide: usize)
     });
     let green_color = palette_match!(palette.green);
     let orange_color = palette_match!(palette.orange);
-    let locked_text = " -- INTERFACE LOCKED -- ";
+    let locked_text = " 🔒 ";
     let shortcut_left_separator = Style::new().fg(text_color).bold().paint(" (");
     let shortcut_right_separator = Style::new().fg(text_color).bold().paint("): ");
     let fullscreen = "FULLSCREEN";
@@ -551,7 +551,7 @@ pub fn locked_floating_panes_are_visible(palette: &Palette) -> LinePart {
     };
     let shortcut_left_separator = Style::new().fg(white_color).bold().paint(" (");
     let shortcut_right_separator = Style::new().fg(white_color).bold().paint(")");
-    let locked_text = " -- INTERFACE LOCKED -- ";
+    let locked_text = " 🔒 ";
     let floating_panes = "FLOATING PANES VISIBLE";

     let len = locked_text.chars().count() + floating_panes.chars().count();

```
4. nix build
5. Run `./result/bin/zellij` and press CTRL+G
6. You will see `-- INTERFACE LOCKED --` instead of `🔒`

### Expected behavior
Changes to the plugins are picked up. This is already working if you patch something in `src` but not plugins.

### Additional context
I believe using `cargo make` instead of `cargo` would somehow help here. I tried to do that myself but had no luck due to my limited experience with Nix & Rust. My naive attempt was as follows:
```nix
final: prev:
{
  zellij = prev.zellij.overrideAttrs (o: {
    nativeBuildInputs = (o.nativeBuildInputs or [ ]) ++ [
      prev.cargo-make
    ];

    patches = (o.patches or [ ]) ++ [
      ./locked-text.patch
    ];

    buildPhase = ''
      cargo make build-release
    '';
  });
}
```
But it failed compilation:
```
error: builder for '/nix/store/dsr471spybfbar1c7qqigvaf44m12wvc-zellij-0.29.1.drv' failed with exit code 1;                                                                                                           
       last 10 log lines:                                                                                                                                                                                             
       >     --> /build/zellij-0.29.1-vendor.tar.gz/textwrap/src/lib.rs:1159:24                                                                                                                                       
       >      |                                                                                                                                                                                                       
       > 1159 |             .collect::<Vec<_>>();                                                                                                                                                                     
       >      |                        ^^^ not found in this scope                                                                                                                                                    
       >                                                                                                                                                                                                              
       > error: build failed                                                                                                                                                                                          
       > [cargo-make][1] ERROR - Error while executing command, exit code: 101                                                                                                                                        
       > [cargo-make][1] WARN - Build Failed.                                                                                                                                                                         
       > [cargo-make] ERROR - Error while running duckscript: Source: Unknown Line: 19 - Error while executing command, exit code: 1                                                                                  
       > [cargo-make] WARN - Build Failed.                                                                                                                                                                            
       For full logs, run 'nix log /nix/store/dsr471spybfbar1c7qqigvaf44m12wvc-zellij-0.29.1.drv'.                                                                                                                    
error: 1 dependencies of derivation '/nix/store/fm0dmx0pqspzzk3d185889ajbvd0xzqq-home-manager-path.drv' failed to build                                                                                               
error: 1 dependencies of derivation '/nix/store/dcxn62m6d3s6mpni4rk43islpf716lxi-system-path.drv' failed to build                                                                                                     
error: 1 dependencies of derivation '/nix/store/9cxn9f8q67lbpr19ym2zly8w8dr973b4-zellij-0.29.1-fish-completions.drv' failed to build                                                                                  
error: 1 dependencies of derivation '/nix/store/hxlvlz5qb62p7vzvjgg063b5cb02b24v-nixos-system-sandbox-22.05.20221018.47edaa3.drv' failed to build 
```
### Notify maintainers

@therealansh @_0x4A6F @abbe @thehedgeh0g
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                                                                                                                                                                                           
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221018.47edaa3`                                                                                                                                            
 - multi-user?: `yes`                                                                                                                                                                                                 
 - sandbox: `yes`                                                                                                                                                                                                     
 - version: `nix-env (Nix) 2.8.1`                                                                                                                                                                                     
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197377
