From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Tue, 19 Apr 2022 06:43:56 +0000
Message-ID: <161925.rc852649880@nixpkgs.nixlore.dev>
In-Reply-To: <161925.rc851718432@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev> <161925.rc851718432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#discussion_r852649880
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -21,18 +21,29 @@ fi
> [...]
>      if [ -z "${i##*/liblto*}" ]; then continue; fi
>      echo patching "$i"
> -    LD_LIBRARY_PATH=$out/lib $LD_BINARY \
> +    LD_LIBRARY_PATH=lib $LD_BINARY \
>          ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
>  done
>  
> -for i in $out/lib/librt-*.so $out/lib/libpcre*; do

Thanks for the explanation, I'm starting to make sense of it a bit. I think in general this does sound like the right direction to go.

Further improvements can always be done in follow-up PRs as well.
