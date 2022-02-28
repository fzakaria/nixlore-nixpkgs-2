From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 28 Feb 2022 10:14:35 +0000
Message-ID: <137939.rc815748429@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r894882360@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r894882360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r815748429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
> @@ -0,0 +1,21 @@
> [...]
> +                  };
> +in
> +buildMongoDB {
> +  version = variants.version;
> +  sha256 = variants.sha256;
> +  patches = [
> +    ./forget-build-dependencies-4-4.patch
> +  ] ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];

```suggestion
    ./asio-no-experimental-string-view-4-4.patch
  ];
```
Or does this break linux?
