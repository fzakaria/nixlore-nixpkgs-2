From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Wed, 24 Nov 2021 21:06:14 +0000
Message-ID: <147081.rc756420353@nixpkgs.nixlore.dev>
In-Reply-To: <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756420353
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -295,9 +352,9 @@ let
>      fetchAttrs = {
>        # cudaSupport causes fetch of ncclArchive, resulting in different hashes
>        sha256 = if cudaSupport then
> -        "10m6qj3kchgxfgb6qh59vc51knm9r9pkng8bf90h00dnggvv8234"
> +        lib.fakeHash

Why does it have to be `lib.fakeHash`? I understand that for darwin you don't need this (and won't hit this condition due to the assert anyway) but for other platforms I assume it should be a real hash?
