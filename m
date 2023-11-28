From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 28 Nov 2023 11:42:26 +0000
Message-ID: <178717.rc1407631291@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1407429966@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1407429966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1407631291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -802,6 +802,28 @@ rec {
> [...]
> +    in
> +    # Get the referenecs of pathListFile, but
> +    # remove the line containing the path to pathListFile
> +    (writeReferencesToFile pathListFile).overrideAttrs (previousAttrs: {
> +      name = "multiple-runtime-deps";
> +      buildCommand = previousAttrs.buildCommand + ''
> +        substituteInPlace "$out" --replace ${lib.escapeShellArg pathListFile}"
> +        " ""

I see. Still looks puzzling so maybe at least a comment would be appropriate. And correctness shouldn't be a concern, because `substituteInPlace` errors out when fails to match anything in the inputs
