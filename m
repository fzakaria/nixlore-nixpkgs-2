From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootstrap-studio: init at 6.0.1
Date: Wed, 25 May 2022 21:29:10 +0000
Message-ID: <171290.rc882130891@nixpkgs.nixlore.dev>
In-Reply-To: <171290.patch.94026f2b2085@nixpkgs.nixlore.dev>
References: <171290@nixpkgs.nixlore.dev> <171290.patch.94026f2b2085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171290#discussion_r882130891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bootstrap-studio/default.nix b/pkgs/development/web/bootstrap-studio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}

```suggestion
    mv $out/bin/${pname}-${version} $out/bin/${pname}
```
