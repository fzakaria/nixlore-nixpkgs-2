From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breitbandmessung runtime error due to unsupported OS
Date: Mon, 28 Mar 2022 20:06:20 +0000
Message-ID: <166132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166132
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `breitbandmessung` results in the following error message showing up:
> Da ist etwas schiefgelaufen...
> Ihr Betriebssystem wird von dieser Anwendung nicht unterstützt

which roughly translates to:
> Something went wrong...
> Your operating system isn't supported by this application.

### Steps To Reproduce
Run `breitbandmessung`, e.g. via `nix run "nixpkgs#breitbandmessung"`.

### Expected behavior
App should run without causing error that prevents usage.

### Additional context
See previous issue #166086 & #166118.

The runtime error is probably related to:
https://github.com/NixOS/nixpkgs/blob/e8ed7bf5202d9117a06f8f85844cc3b3c260fc78/pkgs/applications/networking/breitbandmessung/default.nix#L37-L48

https://github.com/NixOS/nixpkgs/blob/e8ed7bf5202d9117a06f8f85844cc3b3c260fc78/pkgs/applications/networking/breitbandmessung/default.nix#L106-L107

### Notify maintainers
@B4dM4n

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05.20220323.1d08ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - nixpkgs: `/nix/store/hsff9pi1qinxljahr833z0xivr1apx27-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166132
