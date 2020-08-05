From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Wed, 05 Aug 2020 04:56:11 +0000
Message-ID: <93526.rc465472468@nixpkgs.nixlore.dev>
In-Reply-To: <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r465472468
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kata-containers/default.nix b/pkgs/applications/virtualization/kata-containers/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +      sha256 = "6Zr7qwBuidJmKdZL2VGmRlKthWletdc0fRS5kA54CHM=";
> +    };
> +
> +    goPackagePath = "github.com/kata-containers/agent";
> +
> +    inherit setSourceRoot;
> +
> +    nativeBuildInputs = [ pkgconfig go ];

is this a go package? I would probably use `buildGoPackage`, seeing as they still haven't converted to using go modules
