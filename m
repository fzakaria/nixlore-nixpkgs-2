From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 18:49:35 +0000
Message-ID: <181863.rc922881331@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041171413@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041171413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r922881331
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "RCPTT";
> +  version = "2.5.3" ;
> +  name = "${pname}-${version}";
> +  src = fetchzip {
> +    url = "https://download.eclipse.org/rcptt/release/${version}/ide/rcptt.ide-${version}-linux.gtk.x86_64.zip";

Can we somehow parametrize this so that the package could be built for multiple systems?
```suggestion
    url = "https://download.eclipse.org/rcptt/release/${version}/ide/rcptt.ide-${version}-linux.gtk.${system}.zip";
```
