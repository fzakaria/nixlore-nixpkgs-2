From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Sun, 18 Sep 2022 02:23:16 +0000
Message-ID: <158554.rc973650029@nixpkgs.nixlore.dev>
In-Reply-To: <158554.rc849854413@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.rc849854413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r973650029
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +buildGoModule {
> +  inherit pname version;
> +  src = "${src}/service";
> +  vendorSha256 = "sha256-E3UAOaUo28Bztmsy1URr6VNAT7Ice3Gqlh47rnLcHWg=";
> +  subPackages = [ "." ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  preBuild = ''
> +    cp -a ${web} server/router/web

> Can we use a symlink here? It should also be faster.

I tried use symlink but cause build fails
