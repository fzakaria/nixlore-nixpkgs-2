From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Wed, 17 Aug 2022 21:09:40 +0000
Message-ID: <178002.rc948423333@nixpkgs.nixlore.dev>
In-Reply-To: <178002.patch.b0c9efc83620@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.patch.b0c9efc83620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r948423333
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "sha256-PrslSjWkiLJiHnJFuIz2+RU7S446ahcf31nQ6GYfAhU=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
```

See https://github.com/NixOS/nixpkgs/pull/182772#discussion_r930243417
