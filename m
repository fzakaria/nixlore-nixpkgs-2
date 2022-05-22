From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sun, 22 May 2022 22:23:31 +0000
Message-ID: <173799.rc878933963@nixpkgs.nixlore.dev>
In-Reply-To: <173799.rc878748441@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.rc878748441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878933963
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  name = "stash-${version}";
> +
> +  executable = fetchurl {
> +    inherit (plat) sha256;
> +    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
> +    executable = true;
> +  };

Alternatively, name this `stash-bin` and let someone in the future package the non-prebuilt as `stash`.
