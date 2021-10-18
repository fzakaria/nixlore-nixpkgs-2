From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:23:44 +0000
Message-ID: <140792.rc730917302@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730236772@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730236772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730917302
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test.sh b/pkgs/build-support/trivial-builders/test.sh
> @@ -53,4 +55,10 @@ for i in "${!sample[@]}"; do
>      <(nix-store -q --requisites ${sample[$i]} | sort)
>  done
> 
> +echo >&2 Testing string references...
> +for i in "${!sample[@]}"; do
> +  echo >&2 "Checking for #$i ${sample[$i]} in ${stringRefs}"
> +  grep ${sample[$i]} $stringRefs
> +done

Ah, true. I've changed to using `sort` and `diff` now, which simplified the test, too :)
