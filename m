From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4v: 2021.3.2186916 -> 2022.2.2336701, fix ELF patching, add macOS support
Date: Sun, 16 Oct 2022 04:32:42 +0000
Message-ID: <190073.rc996386968@nixpkgs.nixlore.dev>
In-Reply-To: <190073.rc990560433@nixpkgs.nixlore.dev>
References: <190073@nixpkgs.nixlore.dev> <190073.rc990560433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190073#discussion_r996386968
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
> @@ -1,84 +1,40 @@
> [...]
> +in mkDerivation {
> +  pname = "p4v";
> +  version = "2022.2.2336701";
> 
> -  dontFixup = true;
> +  src =
> +    assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system srcs) "p4v is not available for ${stdenv.hostPlatform.system}";
> +    srcs.${stdenv.hostPlatform.system};

Hey @SuperSandro2000, could you clarify which suggestion you meant? I pushed a fix with the former (using `src = srcs.{...} or throw...`). Did you want to switch it to a hardcoded value in the meta block instead?
