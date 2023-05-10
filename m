From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] health: init at 0.94.0
Date: Wed, 10 May 2023 05:55:18 +0000
Message-ID: <230896.rc1189389940@nixpkgs.nixlore.dev>
In-Reply-To: <230896.patch.dd21449c73c2@nixpkgs.nixlore.dev>
References: <230896@nixpkgs.nixlore.dev> <230896.patch.dd21449c73c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230896#discussion_r1189389940
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/health/default.nix b/pkgs/applications/misc/health/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    blueprint-compiler
> +  ];
> +
> +  buildInputs = [
> +    libadwaita
> +    libsecret
> +    tracker
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
    darwin.apple_sdk.frameworks.Foundation
  ];
```
