From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocprofiler: init at 5.3.3
Date: Sun, 27 Nov 2022 21:14:23 +0000
Message-ID: <203226.rc1033010513@nixpkgs.nixlore.dev>
In-Reply-To: <203226.patch.182c27e02f00@nixpkgs.nixlore.dev>
References: <203226@nixpkgs.nixlore.dev> <203226.patch.182c27e02f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203226#discussion_r1033010513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hsa-amd-aqlprofile/default.nix b/pkgs/development/libraries/hsa-amd-aqlprofile/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  rocmVersion = "5.3.3";
> +  modVersion = with lib.strings; concatStrings (intersperse "0" (splitString "." finalAttrs.rocmVersion));
> +  magicVersion = "99";
> +  ubuntuVersion = "22.04";
> +  version = finalAttrs.rocmVersion;
> +
> +  src = fetchurl {
> +    url = "https://repo.radeon.com/rocm/apt/${finalAttrs.rocmVersion}/pool/main/h/${finalAttrs.pname}/${finalAttrs.pname}_1.0.0.${finalAttrs.modVersion}-${finalAttrs.magicVersion}~${finalAttrs.ubuntuVersion}_amd64.deb";

Would recommend to use a with finalAttrs for this one line to reduce code duplication
