From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.16.1, move to buildGoModule
Date: Wed, 29 Jul 2020 08:59:57 +0000
Message-ID: <93827.rc462148106@nixpkgs.nixlore.dev>
In-Reply-To: <93827.patch.0fdcf74c719a@nixpkgs.nixlore.dev>
References: <93827@nixpkgs.nixlore.dev> <93827.patch.0fdcf74c719a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93827#discussion_r462148106
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
> @@ -1,24 +1,23 @@
> [...]
> -
> -  goPackagePath = "github.com/windmilleng/tilt";
> +  vendorSha256 = "1yzqkmjacvzabhw7l70pf3fqkxjd4r1vjniaakwf5k3mr7sj077n";
>  
>    subPackages = [ "cmd/tilt" ];
>  
> -  buildFlagsArray = ("-ldflags=-X main.version=${version} -X main.date=2020-01-25");
> +  buildFlagsArray = [ "-ldflags=-X main.version=${version} -X main.date=2020-07-23" ];

What does this date mean? If that's release date, 0.16.1 was released 2020-07-17. If that's build date, it doesn't make sense here and should be undefined.
