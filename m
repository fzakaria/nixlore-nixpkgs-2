From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Wed, 26 Jul 2023 13:43:18 +0000
Message-ID: <245073.rc1274980164@nixpkgs.nixlore.dev>
In-Reply-To: <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1274980164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      repo = "aws-iot-securetunneling-localproxy";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-ec72bvBkRBj4qlTNfzNPeQt02OfOPA8y2PoejHpP9cY=";
> +    };
> +
> +    nativeBuildInputs = [cmake];
> +
> +    buildInputs = [openssl protobuf3_19 catch2 boost icu];

```suggestion
  nativeBuildInputs = [ cmake ];

  buildInputs = [ openssl protobuf3_19 catch2 boost icu ];

  # causes redefinition of _FORTIFY_SOURCE
  hardeningDisable = [ "fortify3" ];
```
