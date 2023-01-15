From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwndbg: 2022.08.30 -> 2022.12.19
Date: Sun, 15 Jan 2023 23:08:40 +0000
Message-ID: <207110.rc1070709300@nixpkgs.nixlore.dev>
In-Reply-To: <207110.patch.b720d8a06f57@nixpkgs.nixlore.dev>
References: <207110@nixpkgs.nixlore.dev> <207110.patch.b720d8a06f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207110#discussion_r1070709300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -8,38 +8,45 @@
> [...]
> +    unicorn
> +    rpyc
>    ];
> +  binPath = lib.makeBinPath ([
> +    python3.pkgs.pwntools   # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/wrappers/checksec.py#L8
> +  ] ++ lib.optionals stdenv.isLinux [
> +    python3.pkgs.ropper     # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/commands/ropper.py#L30
> +    python3.pkgs.ROPGadget  # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/commands/rop.py#L32

This is an alias:

```suggestion
    python3.pkgs.ropgadget  # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/commands/rop.py#L32
```
