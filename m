From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 18 Aug 2022 02:19:17 +0000
Message-ID: <184395.rc948590505@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc941952146@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc941952146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r948590505
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -232,17 +239,31 @@ let
>        # 4) Patch tensorflow sources to work with later versions of protobuf. See
>        #    https://github.com/google/jax/issues/9534. Note that this should be
>        #    removed on the next release after 0.3.0.
> +      # 5) Patch in https://github.com/bazelbuild/rules_cc/pull/136 to fix the bazel compiler detection on aarch64-darwin

This is a common pattern in other packages in nixpkgs. It's generally preferred to fetchpatch commits rather than PRs/branches, since PRs are mutable. That's an interesting question re commits being deleted... I'm not sure how that's handled. Perhaps they just link to privately controlled forks of repos? Idk...
