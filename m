From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 06:55:04 +0000
Message-ID: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix https://github.com/NixOS/nixpkgs/issues/68518

This PR mainly moves "unstable" from `version` to `pname`. That's how it should be according to the rules in https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming

Also

- fixed some version formatting
- changed `name` to `pname`
- fixed some style issues
- in some cases it was needed to replace `${pname}` with the actual string, so it does not contain "unstable"
- in tmux-plugins, the `pluginName` was changed. i don't know what issues that could cause. can the plugins still be installed?
- in one case (ppx_tools) the "unstable" part was lost. i don't see how it can be added to pname. would it better be part of version than not have it?

I have done everything with some shell magic and reviewed every single file and did some manual clean ups.

```
# Replace pname variable with actual string
for file in $(egrep -lR "version.+=.+unstable" pkgs/); do pname=$(grep -oP '\s*pname = "\K[\w-]+(?=")' $file) && sed -i -E "s/[$]\{pname\}|[$]pname/$pname/g" $file; done

# Add '-unstable' to any pname
for file in $(egrep -lR "version.+=.+unstable" pkgs/); do sed -i '/pname =/s/";$/-unstable&/' $file; done

# Remove '-unstable' from any version
for file in $(egrep -lR "version.+=.+unstable" pkgs/); do sed -i '/version/s/unstable-//' $file; done
```

Since the name attribute was not changed in most cases, this should not trigger a mass rebuild to my understanding.

Please review carefully as this could cause a lot of trouble. I'm still brave enough to try it.

###### Things done

i'm testing it right now and fixing issues

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110442
base-commit: 153ad8bc1e097781f5b8c560c83f0678cd690397
