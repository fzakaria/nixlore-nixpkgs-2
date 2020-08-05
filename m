From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Wed, 05 Aug 2020 06:07:00 +0000
Message-ID: <93526.rc465493695@nixpkgs.nixlore.dev>
In-Reply-To: <93526.rc465472468@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.rc465472468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r465493695
X-GitHub-Login: offlinehacker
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

I intentionally use make here, as it takes care of more things as `buildGoPackage` and I wanted to use their way of building and installing. While I could use `buildGoPackage` for some packages, it only complicates and brings in unnecessary complexity.
