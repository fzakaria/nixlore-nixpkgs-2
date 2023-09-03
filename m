From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: init at 0.4.3
Date: Sun, 03 Sep 2023 00:07:34 +0000
Message-ID: <253005.rc1314039259@nixpkgs.nixlore.dev>
In-Reply-To: <253005.patch.060fc25461de@nixpkgs.nixlore.dev>
References: <253005@nixpkgs.nixlore.dev> <253005.patch.060fc25461de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253005#discussion_r1314039259
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    meson
> +    ninja
> +  ];
> +
> +  # Meson is no longer able to pick up Boost automatically.
> +  # https://github.com/NixOS/nixpkgs/issues/86131
> +  BOOST_INCLUDEDIR = "${lib.getDev boost182}/include";
> +  BOOST_LIBRARYDIR = "${lib.getLib boost182}/lib";

```suggestion
  env = {
    BOOST_INCLUDEDIR = "${lib.getDev boost182}/include";
    BOOST_LIBRARYDIR = "${lib.getLib boost182}/lib";
  };
```
