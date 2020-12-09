From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 09 Dec 2020 00:12:25 +0000
Message-ID: <105026.rc538905634@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc530973089@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc530973089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538905634
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
> @@ -23,7 +23,7 @@ fixDarwinDylibNames() {
>      for fn in "$@"; do
>          if [ -L "$fn" ]; then continue; fi
>          echo "$fn: fixing dylib"
> -        int_out=$(install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
> +        int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)

Yes, if there is a conventional env var for it, go right ahead!
