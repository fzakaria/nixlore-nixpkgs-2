From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 11:43:35 +0000
Message-ID: <115051.rc587401028@nixpkgs.nixlore.dev>
In-Reply-To: <115051.patch.4dc3d2e4eec4@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev> <115051.patch.4dc3d2e4eec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#discussion_r587401028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashdeep/default.nix b/pkgs/tools/security/hashdeep/default.nix
> @@ -17,6 +17,9 @@ in stdenv.mkDerivation {
>      description = "A set of cross-platform tools to compute hashes";
>      homepage = "https://github.com/jessek/hashdeep";
>      license = licenses.gpl2;
> +    # Build fails on Darwin:
> +    # > ./xml.h:103:82: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
> +    # >     void xmlout(const std::string &tag,const int64_t value){ xmlprintf(tag,"","%"PRId64,value); }
>      platforms = with platforms; linux ++ freebsd ++ openbsd;

```suggestion
    broken = stdenv.isDarwin;
    platforms = platforms.all;
```
