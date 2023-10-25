From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 12:43:07 +0000
Message-ID: <260240.rc1371700201@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371700201
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockyou/package.nix b/pkgs/by-name/ro/rockyou/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, fetchFromGitLab
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rockyou";
> +  version = "unstable-2023-05-12";

I do see the point in making rockyou its own package due to it's fame. But the wordlist itself hasn't really been updated, and probably will never be (it says last modified 10 years ago in the repo). When you modify it, it just becomes "rockyou with xyz modifications".

I don't see why we would need to source it from kali when it's already included in `SecLists`. Sure, you might not want to download all wordlists just to use rockyou,  but then it sounds like a better solution to split the derivation into different outputs. Maybe with some kind of package alias?

What do you think?
