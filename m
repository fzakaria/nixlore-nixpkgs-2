From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{fsspec,gcsfs,s3fs}: 2022.8.2 -> 2022.10.0
Date: Tue, 01 Nov 2022 13:54:17 +0000
Message-ID: <198908.rc1010456179@nixpkgs.nixlore.dev>
In-Reply-To: <198908.patch.186bd9088465@nixpkgs.nixlore.dev>
References: <198908@nixpkgs.nixlore.dev> <198908.patch.186bd9088465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198908#discussion_r1010456179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -66,9 +67,13 @@ buildPythonPackage rec {
>      "fsspec"
>    ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = "python3Packages.${pname}";
> +  };
> +

From my point of view it doesn't make sense to add `nix-update-script` to Python modules. `nix-update` worked fine the past for manual updates, as far as I remember, and it also seems to be picked-up for bulk updates.
