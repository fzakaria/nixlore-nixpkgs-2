From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:16:06 +0000
Message-ID: <142825.rc739947016@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739224231@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739224231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739947016
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
> @@ -0,0 +1,98 @@
> [...]
> +  # The output Dhall file has all imports resolved, and then is
> +  # alpha-normalized and binary-encoded.
> +  downloadedEncodedFile =
> +    runCommand
> +      (baseNameOf url)
> +      {
> +        outputHashAlgo = null;
> +        outputHash = hash;

See my other comment about this.
