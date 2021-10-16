From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Sat, 16 Oct 2021 09:10:00 +0000
Message-ID: <140792.rc730236336@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730236336
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test.sh b/pkgs/build-support/trivial-builders/test.sh
> @@ -29,12 +29,14 @@ if [[ -z ${SAMPLE:-} ]]; then
>    sample=( `nix-build test/sample.nix` )
>    directRefs=( `nix-build test/invoke-writeDirectReferencesToFile.nix` )
>    references=( `nix-build test/invoke-writeReferencesToFile.nix` )
> +  stringRefs=`nix-build test/invoke-writeStringReferencesToFile.nix`

I'm not happy about this test being so spread out and merged in with a complicated test runner that it doesn't need. This script only exists because it needs to compare using the `nix-store` command.
Your test should be much simpler that way.
