From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:22:21 +0000
Message-ID: <140792.rc730915911@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730236336@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730236336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730915911
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test.sh b/pkgs/build-support/trivial-builders/test.sh
> @@ -29,12 +29,14 @@ if [[ -z ${SAMPLE:-} ]]; then
>    sample=( `nix-build test/sample.nix` )
>    directRefs=( `nix-build test/invoke-writeDirectReferencesToFile.nix` )
>    references=( `nix-build test/invoke-writeReferencesToFile.nix` )
> +  stringRefs=`nix-build test/invoke-writeStringReferencesToFile.nix`

Yeah, true. I've simplified it and put the test case in `test.nix` instead.
