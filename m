From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 09:49:31 +0000
Message-ID: <120763.rc621051202@nixpkgs.nixlore.dev>
In-Reply-To: <120763@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r621051202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1hj9q3ig7naky3pb3jkl9yjc9xkg0k7js3glxicv0aqffx9hkp3p";
> +  };
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    sh bootstrap && ./configure --prefix $out
> +    runHook postConfigure
> +  '';

```suggestion
  preConfigure = ''
    sh bootstrap
  '';
  
  configureFlags = [ "--prefix=$out" ];
```
