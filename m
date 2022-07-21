From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Thu, 21 Jul 2022 12:06:25 +0000
Message-ID: <168121.rc926594133@nixpkgs.nixlore.dev>
In-Reply-To: <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r926594133
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  offlineCache = fetchYarnDeps {
> +    inherit yarnLock;
> +    sha256 = "sha256-wNzK7qdKNRxAiX3PYkzmGGCn4kZcWS9omNtyqoVljH4=";
> +  };
> +
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;

if you needed to change the package json or the yarn.lock from upstream, I don't think you need to bring those files in nixpkgs.
If you needed to change something in the upstream files, it would be nice to have a comment about what it was so that the next person knowns what needs to be changed for an update.
