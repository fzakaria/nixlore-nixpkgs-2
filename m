From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Wed, 29 Jun 2022 18:49:42 +0000
Message-ID: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS fails to rebuild, with this error: 

```
error: builder for '/nix/store/gx95y8gjkkb8bi4j5zmvqqgav3qhwgn3-keymap.drv' failed with exit code 1;                                                         
       last 10 log lines:
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > lk_add_key called with bad keycode -1
       For full logs, run 'nix log /nix/store/gx95y8gjkkb8bi4j5zmvqqgav3qhwgn3-keymap.drv'.                   
error: 1 dependencies of derivation '/nix/store/wyrvqdjnw5zaic47g134m681fljc187q-stage-1-init.sh.drv' failed to build   
error: 1 dependencies of derivation '/nix/store/fgnbma8sl3vf0yihy7l7kzcsjg6q1gqz-initrd-linux-5.18.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pfhqx1q7n28bkc45l4mn2vhy1vwfalds-nixos-system-jon-laptop-22.11.20220627.020c740.drv' failed to build
```

Here's the full log, as provided by `nix log`:

```
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
unknown keysym 'leftquote'
unknown keysym 'left_double_quotation_mark'
lk_add_key called with bad keycode -1
```


I'm not doing anything differently. It just started throwing this error. I'm not setting key symbols anywhere. 

[My config is here](https://github.com/JonathanReeve/dotfiles/blob/master/dotfiles/flake.nix) and in the files in that directory. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build Nixos from my config.
```nix
  i18n.defaultLocale = "eo";
  console.useXkbConfig = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "colemak";
  };
```
2. Notice that it all breaks with the error above. 
### Expected behavior
A clear and concise description of what you expected to happen.

I expect it not to throw the error above, but to build. 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.4, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(jon): `"nixos"`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179607
