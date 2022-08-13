From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 13 Aug 2022 00:48:09 +0000
Message-ID: <184395.rc944980736@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc941952146@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc941952146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r944980736
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -232,17 +239,31 @@ let
>        # 4) Patch tensorflow sources to work with later versions of protobuf. See
>        #    https://github.com/google/jax/issues/9534. Note that this should be
>        #    removed on the next release after 0.3.0.
> +      # 5) Patch in https://github.com/bazelbuild/rules_cc/pull/136 to fix the bazel compiler detection on aarch64-darwin

I don't think `fetchpatch` will work: the commit is on a PR, so when the PR is merged / closed and the branch deleted it will eventually be garbage collected. I'll remove it then.
