From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: make `ldd` and `ldconfig` paths absolute on Linux
Date: Fri, 02 Dec 2022 20:04:27 +0000
Message-ID: <204072.rc1038489194@nixpkgs.nixlore.dev>
In-Reply-To: <204072.patch.97eaeee77507@nixpkgs.nixlore.dev>
References: <204072@nixpkgs.nixlore.dev> <204072.patch.97eaeee77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204072#discussion_r1038489194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -260,6 +261,13 @@ stdenv.mkDerivation rec {
> [...]
>  
> +    # Make binary paths absolute
> +    ${lib.optionalString stdenv.isLinux ''
> +    substituteInPlace $out/lib/config.sh \
> +      --replace 'ldd' '${glibc}/bin/ldd' \
> +      --replace '/sbin/ldconfig' '${glibc}/bin/ldconfig'
> +    ''}
> +

```suggestion
  '' + lib.optionalString stdenv.isLinux ''
    # Make binary paths absolute
    substituteInPlace $out/lib/config.sh \
      --replace 'ldd' '${glibc}/bin/ldd' \
      --replace '/sbin/ldconfig' '${glibc}/bin/ldconfig'
  '' + ''
```
