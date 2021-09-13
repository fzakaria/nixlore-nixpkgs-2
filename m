From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Mon, 13 Sep 2021 12:05:46 +0000
Message-ID: <128749.rc707269840@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc707125571@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc707125571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r707269840
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  customArgs = [ "name" "hash" "sha256" ];
> +in stdenvNoCC.mkDerivation ({
> +  inherit src production runScripts makeTarball preferLocalBuild;
> +
> +  name = name_;
> +  nativeBuildInputs = [ nodejs_ makeWrapper ];
> +
> +  phases = "unpackPhase patchPhase buildPhase installPhase";

I wasn't aware of this. If anyone else wants to follow up on this, [this](https://github.com/NixOS/nixpkgs/issues/28910) looks like the related issue.
