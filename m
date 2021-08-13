From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk3: replace bugzilla patch with local file.
Date: Fri, 13 Aug 2021 20:54:22 +0000
Message-ID: <133818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133818
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As mentioned in https://github.com/NixOS/nixpkgs/issues/133787, the existing hyperlinked patch returns an xz file that nix isn't too happy about and that makes the build fail with the message:
```
builder for '/nix/store/9cv52mcrm864khwrx3yvvkpm5cpjnsqw-Xft-setting-fallback-compute-DPI-properly.patch.drv' failed with exit code 1; last 10 log lines:
  trying https://bug757142.bugzilla-attachments.gnome.org/attachment.cgi?id=344123
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
  100   169  100   169    0     0    290      0 --:--:-- --:--:-- --:--:--   290
  100   888  100   888    0     0    833      0  0:00:01  0:00:01 --:--:--   833
  error: Normalized patch '/private/tmp/nix-build-Xft-setting-fallback-compute-DPI-properly.patch.drv-0/0g6fhqcv8spfy3mfmxpyji93k8d4p4q4fz1v9a1c1cgcwkz41d7p' is empty (while the fetched file was not)!
  Did you maybe fetch a HTML representation of a patch instead of a raw patch?
  Fetched file was:
  �7zXZ����ִF��!�������X���N�5]�#������q�9����]�E�͌o���%$�����]�Ht�Hަ/p�ѵ�����d��{���;1e����Lx�m�����-�ћ�!��v��r�)Q���<��g%��������8�;��()�%*���Rf�F��<��0��䍒�����H^� 
  [...]
```
I just did a curl | xzcat to get the file and put it in the patches directory to unbreak the build

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133818
base-commit: f5e552ec014d31571818ed31bbb9056fac55b200
