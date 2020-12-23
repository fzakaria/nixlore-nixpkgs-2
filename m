From: "nightmared" <nightmared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: 4.0.0 -> 5.0.0
Date: Wed, 23 Dec 2020 20:20:10 +0000
Message-ID: <107484.rc548203319@nixpkgs.nixlore.dev>
In-Reply-To: <107484.rc548191284@nixpkgs.nixlore.dev>
References: <107484@nixpkgs.nixlore.dev> <107484.rc548191284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107484#discussion_r548203319
X-GitHub-Login: nightmared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yj/default.nix b/pkgs/development/tools/yj/default.nix
> @@ -1,20 +1,20 @@
> [...]
> 
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "0y0n9fsb85qlpf9slwsxzarmfi98asa4x04qp2r8pagl28l0i8wv";
> +
> +  buildFlagsArray = [ "-ldflags=-X main.Version=${version}" ];
> 
>    meta = with stdenv.lib; {
>      description = ''Convert YAML <=> TOML <=> JSON <=> HCL'';

When one calls `yj -v` to see the version of yj installed, `yj` prints the main.Version variable, that defaults to '0.0.0', so the real number is actually supplied at compile time. It also appears to be the way chosen by the developer of the package: https://github.com/sclevine/yj/search?q=Version
Hum sorry, you probably didn't meant that about `buildFlagsArray = [ "-ldflags=-X main.Version=${version}" ];`, but about `inherit version;`, and I admit I shamefully took it and I didn't bothered to edit it. Should I ?
