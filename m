From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Sat, 16 Oct 2021 09:14:15 +0000
Message-ID: <140792.rc730236772@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730236772
X-GitHub-Login: roberth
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

This doesn't detect paths that should _not_ be there. I can imagine a bad change causing `.drv` paths to end up in here for example. That would cause a very large number of store paths to be added to the closure, slowing things down. You could use `sort` and `diff` like the other tests do.
