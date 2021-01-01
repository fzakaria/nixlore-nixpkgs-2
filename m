From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swego: init at 0.7
Date: Fri, 01 Jan 2021 18:05:48 +0000
Message-ID: <108106.rc550791374@nixpkgs.nixlore.dev>
In-Reply-To: <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
References: <108106@nixpkgs.nixlore.dev> <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108106#discussion_r550791374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/swego/default.nix b/pkgs/servers/swego/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  vendorSha256 = "068drahh0aysrm8cr5pgik27jqyk28bsx5130mc2v3xd0xmk8yp1";
> +
> +  buildPhase = ''
> +    go build -ldflags="-s -w" -o $pname src/webserver.go
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Please use postInstall to fix binary names.
