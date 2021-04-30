From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable gssapi/kerberos support
Date: Fri, 30 Apr 2021 00:13:52 +0000
Message-ID: <121071.rc623504897@nixpkgs.nixlore.dev>
In-Reply-To: <121071.patch.81c3f7b8ff75@nixpkgs.nixlore.dev>
References: <121071@nixpkgs.nixlore.dev> <121071.patch.81c3f7b8ff75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121071#discussion_r623504897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -8,6 +8,8 @@ let
>  
>        # This is important to obtain a version of `libpq` that does not depend on systemd.
>        , enableSystemd ? (lib.versionAtLeast version "9.6" && !stdenv.isDarwin)
> +      , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic, libkrb5 ? null

```suggestion
      , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic, libkrb5
```

libkrb5 should never be null and overriding with null is more of an anti pattern.
