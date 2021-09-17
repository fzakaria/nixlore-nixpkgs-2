From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 17 Sep 2021 22:28:55 +0000
Message-ID: <128749.rc711382628@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc707870023@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc707870023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r711382628
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  hash_ =
> +    if hash != "" then { outputHashAlgo = null; outputHash = hash; }
> +    else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
> +    else throw "fetchNodeModules requires a hash for ${name_}";
> +
> +  customArgs = [ "name" "hash" "sha256" ];
> +in stdenvNoCC.mkDerivation ({
> +  inherit src production runScripts makeTarball preferLocalBuild;

Yes, I should add it there for clarity, even though it's pulled in with the other arguments in the last line with `//`.
