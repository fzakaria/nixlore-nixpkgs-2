From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sem: init at 0.28.1
Date: Sun, 12 Jun 2022 18:12:17 +0000
Message-ID: <176928.rc895215312@nixpkgs.nixlore.dev>
In-Reply-To: <176928.rc892644517@nixpkgs.nixlore.dev>
References: <176928@nixpkgs.nixlore.dev> <176928.rc892644517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176928#discussion_r895215312
X-GitHub-Login: necrophcodr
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

@Liberatys yes, you may want to use `install -m755 infile outfile` instead.
