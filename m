From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: init at 0.7.9
Date: Wed, 02 Dec 2020 13:05:15 +0000
Message-ID: <103207.rc534151127@nixpkgs.nixlore.dev>
In-Reply-To: <103207.patch.0262af9cce20@nixpkgs.nixlore.dev>
References: <103207@nixpkgs.nixlore.dev> <103207.patch.0262af9cce20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103207#discussion_r534151127
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/keyboardio/${pname}/releases/download/${pname}-${version}/${pname}-${version}.AppImage";
> +    sha256 = "12w4vv7dwfpvxpc8kpfas90y7yy8mb8dj2096z3vw1bli5lrn3zi";
> +  };
> +
> +  multiPkgs = null;
> +  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [

Why do you transfer the packages from `multiPkgs` to `extraPkgs`?
