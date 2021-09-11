From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods: 1.10.2 -> 1.11.0
Date: Sat, 11 Sep 2021 00:12:07 +0000
Message-ID: <137240.rc706526997@nixpkgs.nixlore.dev>
In-Reply-To: <137240.rc705879034@nixpkgs.nixlore.dev>
References: <137240@nixpkgs.nixlore.dev> <137240.rc705879034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137240#discussion_r706526997
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/cocoapods/update b/pkgs/development/mobile/cocoapods/update
> @@ -5,8 +5,16 @@ set -e
>  
>  cd "$(dirname "${BASH_SOURCE[0]}")"
>  
> +PLATFORM=$(bundler platform | head -n 1 | cut -d ":" -f 2 | cut -c 2-)
>  rm -f Gemfile.lock Gemfile-beta.lock
> +
>  bundler lock

Thank you, I didn't know that environment variable existed!
