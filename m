From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Thu, 16 Sep 2021 18:53:08 +0000
Message-ID: <137939.rc710390037@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r756663346@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r756663346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r710390037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
> @@ -0,0 +1,18 @@
> [...]
> +  };
> +in
> +buildMongoDB {
> +  version = "4.4.8";
> +  sha256 = "15saa2xfkr5xz18kbz64k7g3d6a9pxv8bzsij36w67pndridd6vg";
> +  patches =
> +    [ ./forget-build-dependencies-4-4.patch ]
> +    ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];

```suggestion
  patches = [
    ./forget-build-dependencies-4-4.patch
  ] ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];
```
