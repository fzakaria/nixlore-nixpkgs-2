From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Tue, 14 Sep 2021 03:53:08 +0000
Message-ID: <128749.rc707888204@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc707870023@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc707870023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r707888204
X-GitHub-Login: happysalada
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

Last comment on this, I don't know what is the best practice here. But rather than inheriting variables that are unrelated to mkDerivation (I had to search the codebase to see if those variables where used elsewhere), could it make sense to use those variables directly where they are required? Something like
- remove the inherit runScripts
- inside the build phase have something like
```
''
if  ! ${runScripts} ; then
        NPM_FLAGS+=" --ignore-scripts"
fi
''
```
