From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: python310Packages.langcodes: "ModuleNotFoundError: No module named 'language_data'"
Date: Fri, 08 Jul 2022 12:50:46 +0000
Message-ID: <180712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180712
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Langcodes requires the language_data package for some of its functions to work. When trying to use these functions, it gives the error "ModuleNotFoundError: No module named 'language_data'".

### Steps To Reproduce
Rough piece of nix code from the entire configuration:
```nix
  python-bot = p: with p; with pkgs.python310Packages; [
    langcodes
    # optionally add language-data it does not change anything
    language-data
  ];
  python-with-packages = pkgs.python310.withPackages python-bot;

  home-manager.users.${user-name} = { pkgs, ... }: {
    home.packages = with pkgs; [
       python-with-packages
   };
```
An example of Python code that throws an error:
```python
from langcodes import Language

language = Language.get("en-US")
print(language)
print(language.territory_name()) # This method requires language_data and throws error
```

### Expected behavior
No error?

### Additional context
The Python environment is used as described in the first example at https://nixos.wiki/wiki/Python

### Notify maintainers
@ixxie 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.8-xanmod1, NixOS, 22.05 (Quokka), 22.05.1490.316b762afdb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(denis): `""`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180712
