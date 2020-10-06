From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Tue, 06 Oct 2020 20:59:15 +0000
Message-ID: <99899.rc500592089@nixpkgs.nixlore.dev>
In-Reply-To: <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500592089
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -19,6 +19,14 @@ in
>        sha256 = "14i5jrry6qiap5l2x2jqj7arymllajl3wgnk29ccvr8d45zp4jn1";
>      };
>  
> +    patches = [
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/hzeller/gmrender-resurrect/pull/214.patch";

Links to PR-diffs are unstable. If someone pushes a change to the PR, the diff changes and thus `fetchpatch` fails. You should use a link to the [commit](https://github.com/hzeller/gmrender-resurrect/commit/dc8c4d4dc234311b3099e7f1efadf5d9733c81e9.patch) directly.
