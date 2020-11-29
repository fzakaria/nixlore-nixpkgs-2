From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: Switch to Python 3
Date: Sun, 29 Nov 2020 16:55:05 +0000
Message-ID: <105360.rc532236193@nixpkgs.nixlore.dev>
In-Reply-To: <105360.rc532234860@nixpkgs.nixlore.dev>
References: <105360@nixpkgs.nixlore.dev> <105360.rc532234860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105360#discussion_r532236193
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      wrapProgram $out/bin/criu \
>        --prefix PATH : ${lib.makeBinPath [ iptables ]}

In this case it should be fine since `criu` is an ELF binary:
```
result
├── bin
│   ├── compel
│   ├── crit
│   ├── .crit-wrapped
│   ├── criu
│   └── .criu-wrapped
├── lib
[...]
```

Or am I missing anything?
