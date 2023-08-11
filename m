From: "waldyrious" <waldyrious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode 1.81.0 requires libsecret
Date: Fri, 11 Aug 2023 14:49:27 +0000
Message-ID: <248546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248546
X-GitHub-Login: waldyrious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since 1.81.0, VSCode is prompting me with the following error: 

> You're running in a GNOME environment but the OS keyring is not available for encryption. Ensure you have gnome-keyring or another libsecret compatible implementation installed and running.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install/upgrade vscode@1.81.0
2. Open vscode
3. See the error quoted above (screenshot below)

### Expected behavior
No keyring-related error.

### Screenshots

![Screenshot from 2023-08-11 15-25-35](https://github.com/NixOS/nixpkgs/assets/478237/1373fc35-ea0b-4252-8a97-f2ca42c55588)

### Additional context
The error message points to [this troubleshooting page](https://code.visualstudio.com/docs/editor/settings-sync#_troubleshooting-keychain-issues), but the instructions there didn't help me. Here is the log I get with the verbose command recommended there:

```console
$ code --verbose --vmodule="*/components/os_crypt/*=1"
⋮
[1112331:0811/152809.984821:VERBOSE1:key_storage_util_linux.cc(54)] Password storage detected desktop environment: UNITY
[1112331:0811/152809.984837:VERBOSE1:key_storage_linux.cc(122)] Selected backend for OSCrypt: GNOME_ANY
[1112331:0811/152809.984986:VERBOSE1:libsecret_util_linux.cc(111)] Could not load libsecret-1.so.0: libsecret-1.so.0: cannot open shared object file: No such file or directory
[1112331:0811/152809.985003:WARNING:key_storage_linux.cc(177)] OSCrypt tried Libsecret but couldn't initialise.
[1112331:0811/152809.985101:WARNING:keyring_util_linux.cc(76)] Could not load libgnome-keyring.so.0: libgnome-keyring.so.0: cannot open shared object file: No such file or directory
[1112331:0811/152809.985113:WARNING:key_storage_linux.cc(190)] OSCrypt tried Keyring but couldn't initialise.
[1112331:0811/152809.985128:VERBOSE1:key_storage_linux.cc(142)] OSCrypt did not initialize a backend.
⋮
```

Searching for this online (or in this issue tracker) didn't yield many matches, but I did find [this page in Japanese](https://incipe.dev/blog/post/using-visual-studio-code-insiders-under-home-manager/) that seems to be working around a similar issue. Here's the [google-translated version](https://incipe-dev.translate.goog/blog/post/using-visual-studio-code-insiders-under-home-manager/?_x_tr_sl=auto&_x_tr_tl=en&_x_tr_hl=en&_x_tr_pto=wapp), in case it helps.

### Notify maintainers

@eadwu @synthetica @maxeaubrey @bobby285271 @Enzime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-26-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(waldir.pimenta): `"nixpkgs"`
 - nixpkgs: `/home/waldir.pimenta/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248546
