From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 0.23.0 -> 0.24.2
Date: Thu, 15 Apr 2021 18:11:08 +0000
Message-ID: <119554.rc614288891@nixpkgs.nixlore.dev>
In-Reply-To: <119554.patch.99c55b865d01@nixpkgs.nixlore.dev>
References: <119554@nixpkgs.nixlore.dev> <119554.patch.99c55b865d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119554#discussion_r614288891
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/firecracker/default.nix b/pkgs/applications/virtualization/firecracker/default.nix
> @@ -1,41 +1,36 @@
> [...]
> -    aarch64-linux = "0zyx7md54w0fhqk1anfyjfdqrkg2mjyy17y9jk17p34yrw8j9y29";
> -  };
>  
> -  jailer-bin = fetchbin "jailer" {
> -    x86_64-linux  = "15slr2azqvyqlhvlh7zk1n0rkfq282kj0pllp19r0yl1w8ns1gw5";
> -    aarch64-linux = "1d92jhd6fb7w7ciz15rcfp8jf74r2503w2fl1b6pznpc8h4qscfd";
> +  dlbin = sha256: fetchurl {
> +    url    = "${baseurl}/v${version}/firecracker-v${version}-${suffix}.tgz";

I don't think I've ever seen aligned assignment in nixpkgs
