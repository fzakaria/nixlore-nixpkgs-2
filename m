From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daemon: Fix compilation on darwin
Date: Mon, 14 Dec 2020 22:24:11 +0000
Message-ID: <105640.rc542869256@nixpkgs.nixlore.dev>
In-Reply-To: <105640.patch.a486fbc8692f@nixpkgs.nixlore.dev>
References: <105640@nixpkgs.nixlore.dev> <105640.patch.a486fbc8692f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105640#discussion_r542869256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/daemon/default.nix b/pkgs/tools/system/daemon/default.nix
> @@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0b17zzl7bqnkn7a4pr3l6fxqfmxfld7izphrab5nvhc4wzng4spn";
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out)" ] ++ stdenv.lib.optional stdenv.isDarwin [ "CC=cc" ];

```suggestion
  makeFlags = [
    "PREFIX=$(out)"
    "CC=${stdenv.cc.targetPrefix}cc"
  ];
```
