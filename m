From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Wed, 10 May 2023 14:02:41 +0000
Message-ID: <230971.rc1189961942@nixpkgs.nixlore.dev>
In-Reply-To: <230971.rc1189836168@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.rc1189836168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1189961942
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -22,23 +23,32 @@ let
> [...]
> -    cargoSha256 = "sha256-XsAmVYWPPnY0cgBzpO2aWx/fh85fKr8kMO98cDMzOKk=";
> +    inherit src version patches;
> +    cargoSha256 = "sha256-VW9DmSh9jvqFCZjH1SAYkydSGjXSVEbv4CmtoJBiw5Y=";
>  
> -    patchFlags = [ "-p4" ];
> +    postPatch = ''
> +      cd apps/desktop/desktop_native
> +    '';

As mentioned in the commit message, using `sourceRoot` results in the patches not applying, because the `cd` happens before `patchPhase`.

- Using `patchFlags = [ "-p4" ]` is not viable because if will still fail due to non-existent files as it tries to patch files that exist in the source outside `sourceRoot`.
- Using `prePatch = "pushd ../../.."; postPatch = "popd";` starts becomes very awkward because we also then need to `chmod +w` everything, since `unpackPhase` only did it for the `sourceRoot`.
- Manually separating the patches to be applied to the whole root and just this subtree is possible, but IMO it’s not the most sustainable as then we have start vendoring patches and scrutinizing the difference in patches becomes necessary.

Do you have a suggestion? How do other pkgs solve the problem of applying upstream tree-wide patches to a narrow sourceRoot?
