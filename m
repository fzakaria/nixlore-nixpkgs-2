From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Fri, 16 Apr 2021 17:15:34 +0000
Message-ID: <119454.rc615006041@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615006041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -453,6 +461,11 @@ in
>        pcre
>        xorg.libpthreadstubs
>        xorg.libXdmcp
> +    ] ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
> +    buildInputs = [ libdatrie libthai ] ++ lib.optionals stdenv.isLinux [

```suggestion
    buildInputs = [ libdatrie libthai ]
      ++ lib.optionals stdenv.isLinux [
```
