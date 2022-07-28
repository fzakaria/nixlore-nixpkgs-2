From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 19:41:39 +0000
Message-ID: <182807.rc932607244@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.b147fda6852b@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.b147fda6852b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r932607244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -361,6 +361,10 @@ rec {
>      gnuabin32    = { abi = "n32"; };
>      muslabin32   = { abi = "n32"; };
>  
> +    gnuabielfv2  = { abi = "elfv2"; };
> +    muslabielfv2 = { abi = "elfv2"; };

```suggestion
```

> On the other hand, some packages just don't work with ELFv1, for example the whole musl libc.

In that case we don't need `abi.muslabielfv2`, right?  I mean it's the same thing as `abi.musl` on PowerPC.
