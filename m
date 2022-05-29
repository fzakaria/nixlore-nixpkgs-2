From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: add maintainer script getHashes
Date: Sun, 29 May 2022 10:10:24 +0000
Message-ID: <174765.rc884245636@nixpkgs.nixlore.dev>
In-Reply-To: <174765.rc884146529@nixpkgs.nixlore.dev>
References: <174765@nixpkgs.nixlore.dev> <174765.rc884146529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174765#discussion_r884245636
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/getHashes.sh b/pkgs/shells/powershell/getHashes.sh
> @@ -0,0 +1,40 @@
> [...]
> +
> +        hash=$(nix hash path $exDest)
> +
> +        output=""
> +        output+=$'\n'"$plat $arch"
> +        output+=$'\n'"$hash"
> +        output+=$'\n\n\n'
> +        echo "$output" >&2

I originally had the idea to have it after each download, but wget is too verbose, so it got lost, so I added it at the end and moved the intermittent output to stderr. But whatever
