From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zsh prefers completions shipped with Zsh over completions shipped with installed packages
Date: Mon, 24 Oct 2022 07:27:12 +0000
Message-ID: <197502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197502
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NixOS Zsh module currently sets the fpath in a way in which completions shipped with Zsh are preferred over completions included in an installed package.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Deploy a NixOS system.
```nix
programs.zsh = {
  enable = true;
  enableCompletion = true;
};
```
2. Type `curl -<TAB>`
3. Observe that no completions are shown, because the completion shipped with Zsh does not handle options (compare with `curl <TAB>`)

### Expected behavior
Completions shipped with packages installed into profiles should be preferred over completions shipped with Zsh.

### Notify maintainers
No maintainers are set, so I’ll just ping @Mic92 and @nrdxp.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221022.3933d8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(seb): `""`
 - nixpkgs: `/etc/nixpkgs/channels/stable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197502
