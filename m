From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 07 Feb 2022 16:26:03 +0000
Message-ID: <158486.c1031660931@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1031660931
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~As for the `goPackagePath`, the official one (the one explicitly written in each repo) is used. For example, the `goPackagePath` of `singularity-legacy` is `github.com/hpcng/singularity` and `singularity-ce` `github.com/sylabs/singularity`. The change of this variable should not be noticeable by most user and the toolchain, since Singularity/Apptainer is meant to be used as an application instead of a library. For those who use in as a library, this PR enables them to choose the goPackagePath corresponding to the source. Users can just `override` the derivation should they want to mix the source and the path, and the time to build is minimal.~

~By the way, should we use `buildGoModule` instead of `buildGoPackage`? The Nixpkgs Manue seems to recommend the former.~

Update: Switched to `buildGoModule`.
