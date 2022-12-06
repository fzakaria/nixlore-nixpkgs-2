From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Tue, 06 Dec 2022 20:13:14 +0000
Message-ID: <203989.rc1041411886@nixpkgs.nixlore.dev>
In-Reply-To: <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1041411886
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -47,7 +56,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "CC=${stdenv.cc.targetPrefix}cc"
> -  ];
> +  ]
> +  ++ (if enableReplxx then ["REPLXX=1"] else []);

```suggestion
  ++ lib.optional enableReplxx "REPLXX=1";
```
