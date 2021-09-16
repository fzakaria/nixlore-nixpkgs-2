From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Thu, 16 Sep 2021 18:52:43 +0000
Message-ID: <137939.rc710389700@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r756663346@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r756663346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r710389700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
> @@ -0,0 +1,18 @@
> [...]
> +  };
> +in
> +buildMongoDB {
> +  version = "5.0.2";
> +  sha256 = "05g3ch0dnn9qf7xd2l1i2fq7m20hhz1qpvd7bri0khk8fm744xw8";
> +  patches =
> +    [ ./forget-build-dependencies-4-4.patch ]
> +    ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];

```suggestion
  patches = [
    ./forget-build-dependencies-4-4.patch
  ] ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];
```
