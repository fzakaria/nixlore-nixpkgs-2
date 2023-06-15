From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode/vscodium: Random crashes
Date: Thu, 15 Jun 2023 20:39:57 +0000
Message-ID: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

see below

```
programs.vscode = {
      enable = true;
      extensions = with pkgs.vscode-extensions; [
        brandonkirbyson.solarized-palenight
        jnoortheen.nix-ide
      ];
      mutableExtensionsDir = false;
      package = pkgs.symlinkJoin {
        inherit (pkgs.vscode) pname version;

        name = "vscode-sebtm";
        paths = [ pkgs.nil pkgs.nixfmt pkgs.vscode ];

        # buildInputs = [ pkgs.makeWrapper ];

        /* postBuild = ''
             mv $out/bin/code $out/bin/code-wrapper1
             makeWrapper $out/bin/code-wrapper1 $out/bin/code --prefix PATH : ${
               lib.makeBinPath [ pkgs.nil ]
             }
           '';
        */
      };
      userSettings = {
        files.autoSave = "afterDelay";
        nix = let formatter = "nixfmt";
        in {
          enableLanguageServer = true;
          formatterPath = formatter;
          serverPath = "nil";
          serverSettings.nil = {
            # diagnostics.ignored = ["unused_binding" "unused_with"];
            formatting.command = [ formatter ];
          };
        };
        telemetry.telemetryLevel = "off";
        workbench = {
          colorTheme = "Solarized-Palenight";
          startupEditor = "none";
        };
      };
    };
```

Added plugin:
```
      brandonkirbyson.solarized-palenight = buildVscodeMarketplaceExtension {
        mktplcRef = {
          name = "solarized-palenight";
          publisher = "BrandonKirbyson";
          version = "1.0.1";
          sha256 = "sha256-vVbaHSaBX6QzpnYMQlpPsJU1TQYJEBe8jq95muzwN0o=";
        };
        meta = {
          license = lib.licenses.mit;
        };
      };

```

### Steps To Reproduce
Steps to reproduce the behavior:
Start vscode or sometimes while using (first one is while opening new windows by shortcut) second by trying to reeopen after crash.

### Expected behavior
Open windows, Open vscode

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@eadwu @synthetica @maxeaubrey @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.7, NixOS, 23.11 (Tapir), 23.11.20230614.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/dqf2fgabx75j72mvk18dnkdkdm304qpg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237978
