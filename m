From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nls
Date: Sat, 07 Oct 2023 22:26:10 +0000
Message-ID: <259532.c1751843730@nixpkgs.nixlore.dev>
In-Reply-To: <259532@nixpkgs.nixlore.dev>
References: <259532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259532#issuecomment-1751843730
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit fragile as it inherits stuff like `updateScript`, so it's probably not a great idea:

```
nix-repl> builtins.attrNames nls
[ "PKG_CONFIG_ALLOW_CROSS" "__darwinAllowLocalNetworking" "__ignoreNulls" "__impureHostDeps" "__propagatedImpureHostDeps" "__propagatedSandboxProfile" "__sandboxProfile" "__structuredAttrs" "all" "args" "buildAndTestSubdir" "buildInputs" "builder" "cargoBuildFeatures" "cargoBuildFlags" "cargoBuildNoDefaultFeatures" "cargoBuildType" "cargoCheckFeatures" "cargoCheckNoDefaultFeatures" "cargoCheckType" "cargoDeps" "cmakeFlags" "configureFlags" "configurePhase" "depsBuildBuild" "depsBuildBuildPropagated" "depsBuildTarget" "depsBuildTargetPropagated" "depsHostHost" "depsHostHostPropagated" "depsTargetTarget" "depsTargetTargetPropagated" "doCheck" "doInstallCheck" "drvAttrs" "drvPath" "inputDerivation" "mesonFlags" "meta" "name" "nativeBuildInputs" "nls" "out" "outPath" "outputName" "outputSpecified" "outputs" "override" "overrideAttrs" "overrideDerivation" "passthru" "patchRegistryDeps" "patches" "pname" "postInstall" "postUnpack" "propagatedBuildInputs" "propagatedNativeBuildInputs" "src" "stdenv" "strictDeps" "system" "type" "updateScript" "userHook" "version" ]
```


We could also just make a symlink wrapper I suppose. I think having it discoverable with `meta` fields is pretty important though.
