From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiche: init at version 0.9.1
Date: Fri, 23 Oct 2020 15:33:21 +0000
Message-ID: <101469.rc510968403@nixpkgs.nixlore.dev>
In-Reply-To: <101469.rc510945838@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev> <101469.rc510945838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469#discussion_r510968403
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fiche/default.nix b/pkgs/servers/fiche/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/solusipse/${pname}/archive/${version}.tar.gz";
> +    sha256 = "TODO";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv fiche $out/bin

So just replace those two lines with this?
```
install -m 0755 fiche $out/bin
```
