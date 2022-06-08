From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sem: init at 0.28.1
Date: Wed, 08 Jun 2022 17:03:56 +0000
Message-ID: <176928.rc892644517@nixpkgs.nixlore.dev>
In-Reply-To: <176928.patch.63dd9190dc07@nixpkgs.nixlore.dev>
References: <176928@nixpkgs.nixlore.dev> <176928.patch.63dd9190dc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176928#discussion_r892644517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sem/default.nix b/pkgs/development/tools/sem/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  vendorSha256 = "sha256-fr88hZ8xxAeneRjUUDG/SrLu1hTU2C6iQltKgbjN+uU=";
> +  subPackages = [ "." ];
> +
> +  ldflags = [ "-X main.version=${version}" "-X main.buildSource=nix" ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/sem

maybe there is a better way? :D
