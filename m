From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget: 6.3.1.1 -> 6.6.1.2, move out of dotnetPackages
Date: Tue, 26 Sep 2023 17:55:17 +0000
Message-ID: <255386.rc1337590505@nixpkgs.nixlore.dev>
In-Reply-To: <255386.patch.78dd0f11859a@nixpkgs.nixlore.dev>
References: <255386@nixpkgs.nixlore.dev> <255386.patch.78dd0f11859a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255386#discussion_r1337590505
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/${attrs.pname}

Missing a `runHook preInstall` at the beginning, and a `runHook postInstall` at the end
