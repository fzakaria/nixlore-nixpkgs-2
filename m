From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: filter packages depending on filtered packages
Date: Fri, 15 Oct 2021 11:40:29 +0000
Message-ID: <141260.rc729745528@nixpkgs.nixlore.dev>
In-Reply-To: <141260.patch.7ff9ca1576a3@nixpkgs.nixlore.dev>
References: <141260@nixpkgs.nixlore.dev> <141260.patch.7ff9ca1576a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141260#discussion_r729745528
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -79,6 +80,8 @@ stdenv.mkDerivation (removeAttrs ({
>          out = { homepage = "https://${domain}/${owner}/${repo}"; };
>        }] {}) //
>      optionalAttrs (fetched.broken or false) { coqFilter = true; broken = true; }) //
> +    # Filter packages that depend on filtered packages
> +    optionalAttrs (any (p: p.meta.coqFilter or false) propagatedBuildInputs) { coqFilter = true; } //

What about `buildInput` too?
