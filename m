From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Mon, 03 Jan 2022 22:18:11 +0000
Message-ID: <150618.rc777731051@nixpkgs.nixlore.dev>
In-Reply-To: <150618.rc777322679@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev> <150618.rc777322679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#discussion_r777731051
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -1,28 +1,15 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace jpm \
> -      --replace '/usr/bin/env janet' $out/bin/janet \
> -      --replace /usr/local/lib/janet $out/lib \
> -      --replace /usr/local           $out
> -
> -    substituteInPlace janet.1 \
> -      --replace /usr/local/lib/janet $out/lib

It depends what you mean by default, If we change it is it really the default now? Did they mean the upstream default?

To me it is clear they meant the upstream default due to this sentence:
```
and defaults to  /usr/local/lib/janet  on  Linux/Posix
```

Updating this does not make sense because Nixos is not 'Linux/Posix' and the sentence would not be accurate if this path was pointing into the nix store.

If upstream intended for that to match the user PREFIX I think upstream should make that decision by adding to their install script.
