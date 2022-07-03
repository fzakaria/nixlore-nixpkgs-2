From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sun, 03 Jul 2022 11:01:13 +0000
Message-ID: <175649.rc912469000@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909507440@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909507440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r912469000
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -259,13 +266,16 @@ else let
> [...]
>      (removeAttrs attrs
> -      ["meta" "passthru" "pos"
> +      (["meta" "passthru" "pos"
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"])
> +       "sandboxProfile" "propagatedSandboxProfile"]

Oh, the link is broken now :(.
I meant to say that since we have `env`, we can stop using `attrs` to define environment variables, and we probably should. 
If we make such a change, the `mkDerivation` arguments become a record instead of a record+dictionary, which is a significant quality improvement.
