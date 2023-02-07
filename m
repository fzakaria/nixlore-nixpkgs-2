From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Tue, 07 Feb 2023 13:02:32 +0000
Message-ID: <214929.rc1098631887@nixpkgs.nixlore.dev>
In-Reply-To: <214929.rc1098094241@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.rc1098094241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1098631887
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -4,6 +4,8 @@
>  , cmake
>  }:
>  
> +let isCross = stdenv.hostPlatform.system != stdenv.buildPlatform.system; in

I've made the change to `canExecute`. But the sad part is building/testing it. Building staging is not fun. (It is still building.)
