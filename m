From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix shellcheck lint
Date: Mon, 15 Nov 2021 14:03:12 +0000
Message-ID: <145830.rc749354274@nixpkgs.nixlore.dev>
In-Reply-To: <145830.rc748791095@nixpkgs.nixlore.dev>
References: <145830@nixpkgs.nixlore.dev> <145830.rc748791095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145830#discussion_r749354274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
> @@ -1,10 +1,13 @@
> [...]
> -unzip -j $dist -d $out/share/keen4
> +# shellcheck source=/dev/null
> +source "${stdenv:?}"/setup
> 
> -mkdir -p $out/bin
> -cat > $out/bin/keen4 <<EOF
> +mkdir -p "${out:?}"/share/keen4
> +unzip -j "${dist:?}" -d "${out:?}"/share/keen4

I prefer quoted whole too.
