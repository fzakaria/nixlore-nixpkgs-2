From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 12:02:46 +0000
Message-ID: <120763.rc622107918@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r646964941@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r646964941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622107918
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,36 @@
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

  configureFlags = [ "--prefix=${placeholder "out"}" ];
```

@SuperSandro2000 `$out` -> `${placeholder "out"}` in flags, otherwise you get garbage results.

> `/nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/mkdir -p 'ut/bin'`
