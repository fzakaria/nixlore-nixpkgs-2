From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Tue, 13 Jun 2023 21:27:27 +0000
Message-ID: <235466.rc1228714021@nixpkgs.nixlore.dev>
In-Reply-To: <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1228714021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/semgrep-core.nix b/pkgs/tools/security/semgrep/semgrep-core.nix
> @@ -1,21 +1,48 @@
> [...]
> +    unzip
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unzip $src
> +    runHook postUnpack
> +  '';

Isn't this the default when unzip is added to nativeBuildInputs?
