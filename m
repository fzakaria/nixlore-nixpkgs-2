From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 26 Mar 2023 12:56:39 +0000
Message-ID: <153072.rc1148549270@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r1148549270
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine/default.nix b/pkgs/tools/admin/nomachine/default.nix
> @@ -0,0 +1,240 @@
> [...]
> +    else if stdenv.hostPlatform.system == "i686-linux"
> +    then
> +      fetchurl
> +        {
> +          url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
> +          sha256 = "sha256-UDvrjb/2rXvSvpiA+UwiVi4YyXhFLNiEtrszqjAPGXc=";
> +        }
> +    else throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";

meta.platforms already do that, you can just use null as the fallback or use a attrset
