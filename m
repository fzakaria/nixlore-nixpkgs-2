From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 18:46:53 +0000
Message-ID: <164712.rc833611628@nixpkgs.nixlore.dev>
In-Reply-To: <164712.r919281314@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.r919281314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r833611628
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coqui-trainer/conqui-trainer.patch b/pkgs/development/python-modules/coqui-trainer/conqui-trainer.patch
> @@ -0,0 +1,24 @@
> +diff --git a/requirements.txt b/requirements.txt

Like @mweinelt, I generally prefer sed/substituteInPlace/etc instead of checked-in patch files. Patch files are much harder to update once a new version comes around. Using sed/substituteInPlace usually has a longer shelf-life.

But more importantly this patch file is no longer necessary since we can `fetchpatch` the upstream PR https://github.com/coqui-ai/Trainer/pull/21.
