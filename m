From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootstrap-studio: init at 6.0.1
Date: Thu, 05 May 2022 05:56:39 +0000
Message-ID: <171290.rc865573651@nixpkgs.nixlore.dev>
In-Reply-To: <171290.patch.94026f2b2085@nixpkgs.nixlore.dev>
References: <171290@nixpkgs.nixlore.dev> <171290.patch.94026f2b2085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171290#discussion_r865573651
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bootstrap-studio/default.nix b/pkgs/development/web/bootstrap-studio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "https://bootstrapstudio.io/releases/desktop/${version}/Bootstrap%20Studio.AppImage";
> +    sha256 = "sha256-piRqIB/bCF0IBZfXdlXrc7gmPTIUDbk8xhP7X5ozyWg=";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit name src;

```suggestion
  inherit pname version src;
```
