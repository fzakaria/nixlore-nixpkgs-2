From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.11 -> 7.0.1
Date: Thu, 22 Apr 2021 03:01:32 +0000
Message-ID: <120130.rc618047027@nixpkgs.nixlore.dev>
In-Reply-To: <120130.patch.1147c815df53@nixpkgs.nixlore.dev>
References: <120130@nixpkgs.nixlore.dev> <120130.patch.1147c815df53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120130#discussion_r618047027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ace/default.nix b/pkgs/development/libraries/ace/default.nix
> @@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
>      "-Wno-error=format-security"
>    ];
>  
> -  patchPhase = ''substituteInPlace ./MPC/prj_install.pl \
> -    --replace /usr/bin/perl "${perl}/bin/perl"'';
> +  postPatch = ''substituteInPlace ./MPC/prj_install.pl \
> +    --replace "/usr/bin/env perl" "${perl}/bin/perl"'';

```suggestion
  postPatch = ''
    patchShebang ./MPC/prj_install.pl
  '';
```

Is that a shebang?
