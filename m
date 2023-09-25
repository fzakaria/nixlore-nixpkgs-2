From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: init at unstable-2023-09-06
Date: Mon, 25 Sep 2023 20:59:46 +0000
Message-ID: <241197.rc1336383843@nixpkgs.nixlore.dev>
In-Reply-To: <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
References: <241197@nixpkgs.nixlore.dev> <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241197#discussion_r1336383843
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  buildPhase = ''
> +    cd grimblast && make
> +  '';

For just changing the build dir, we should use `sourceRoot` instead as it's designed for this:
```suggestion
   sourceRoot = "${finalAttrs.src.name}/grimblast";
```
