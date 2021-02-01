From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Mon, 01 Feb 2021 13:16:09 +0000
Message-ID: <111151.rc567815711@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc567457114@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc567457114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567815711
X-GitHub-Login: 06kellyjac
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

Switching to https://github.com/msteen/nix-prefetch allowed me to use `fetchzip`
https://github.com/NixOS/nix/issues/4499#issuecomment-770833444
