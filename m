From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Sun, 31 Jan 2021 17:25:20 +0000
Message-ID: <111151.rc567457114@nixpkgs.nixlore.dev>
In-Reply-To: <111151.patch.6a19b8547a1f@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.patch.6a19b8547a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567457114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = let
> +    inherit (stdenv.hostPlatform) system;
> +    suffix = {
> +      x86_64-linux = "linux_amd64";
> +      aarch64-linux = "linux_arm64";
> +      x86_64-darwin = "darwin_amd64";
> +    }."${system}" or (throw "Unsupported system: ${system}");
> +    fetchsrc = sha256: fetchurl {

I think you can use fetchzip here and remove the unzip package and unpackPhase.
