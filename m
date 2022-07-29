From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass.withExtensions: Bash completion does not work for extensions
Date: Fri, 29 Jul 2022 08:03:01 +0000
Message-ID: <183604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183604
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bash completion does not work for `pass` extensions.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.pass.withExtensions (p: with p; [ pass-otp ]);`.
2. Try to autocomplete `pass otp ...`
3. Nothing autocompletes.

### Expected behavior
Autocompletion works.

### Additional context
This happens because bash sources files alphabetically and `pass-otp` comes after `pass`, but `pass` has this snippet which waits for specific functions to be already defined.
```bash
        # To add completion for an extension command define a function like this:
        # __password_store_extension_complete_<COMMAND>() {
        #     COMPREPLY+=($(compgen -W "-o --option" -- ${cur}))
        #     _pass_complete_entries 1
        # }
        #
        # and add the command to the $PASSWORD_STORE_EXTENSION_COMMANDS array
        if [[ " ${PASSWORD_STORE_EXTENSION_COMMANDS[*]} " == *" ${COMP_WORDS[1]} "* ]] && type "__password_store_extension_complete_${COMP_WORDS[1]}" &> /dev/null; then
            "__password_store_extension_complete_${COMP_WORDS[1]}"

```The simplest fix would be to rename completion files for extensions so that they would be sourced early. I've managed to do this locally (with home-manager) by sourcing completion for `pass-otp` before `pass` like so:
```nix
    config.home-manager.users.azahi.programs = {
      password-store = {
        enable = true;
        package = pkgs.pass.withExtensions (p: with p; [ pass-otp ]);
      };

      # A dirty little hack to make completions for "otp" to work.
      bash.initExtra =
        let
          completions = "${config.home-manager.users.azahi.programs.password-store.package}/share/bash-completion/completions";
        in
        mkAfter ''
          source ${completions}/pass-otp
          source ${completions}/pass
        '';
    };
```
### Notify maintainers
@jwiegley @tadfisher @toon23 @fpletz @lovek323 @globin @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[azahi@melian:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220727.8f73de2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/5cl635zjm98mcd91gs5y29c5ix5nab34-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183604
