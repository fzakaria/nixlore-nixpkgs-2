From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 14:49:29 +0000
Message-ID: <254916.rc1537720564@nixpkgs.nixlore.dev>
In-Reply-To: <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1537720564
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
> @@ -0,0 +1,74 @@
> [...]
> +  cudaCapabilities = cudaPackages.cudaFlags.cudaCapabilities;
> +  # E.g. [ "80" "86" "90" ]
> +  cudaArchitectures = (builtins.map cudaPackages.cudaFlags.dropDot cudaCapabilities);
> +  cudaArchitecturesString = lib.strings.concatStringsSep ";" cudaArchitectures;
> +in
> +effectiveStdenv.mkDerivation (finalAttrs: {
> +  pname = "fastdeploy-ppocr";
> +  version = "20231009-unstable";

```suggestion
  version = "0-unstable-2023-10-09";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
