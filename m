From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkpasswd: Include support for more hash methods
Date: Fri, 29 Oct 2021 14:36:08 +0000
Message-ID: <143661.rc739289242@nixpkgs.nixlore.dev>
In-Reply-To: <143661.patch.365f3a591876@nixpkgs.nixlore.dev>
References: <143661@nixpkgs.nixlore.dev> <143661.patch.365f3a591876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143661#discussion_r739289242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
> @@ -1,11 +1,11 @@
> [...]
>    name = "mkpasswd-${whois.version}";
>  
>    src = whois.src;
>  
> -  nativeBuildInputs = [ perl ];
> +  nativeBuildInputs = [ libxcrypt perl pkg-config ];
>  
>    preConfigure = whois.preConfigure;

```suggestion
  inherit (whois) preConfigure;
```
