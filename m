From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sun, 10 Dec 2023 04:50:29 +0000
Message-ID: <257100.rc1421683926@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1421683926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,23 @@
> [...]
> +      lib = (import ./lib).extend libVersionInfoOverlay;
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> +      overlays.setLibVersionInfo = final: prev: {
> +        lib = prev.lib.extend libVersionInfoOverlay;
> +      };

```suggestion
```

This is not a Nixpkgs overlay, but a `lib` overlay. It seems unnecessary, and confusing.

We can discuss it more, or first merge without this, because it is not essential.
