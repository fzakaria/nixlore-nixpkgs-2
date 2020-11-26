From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:46:30 +0000
Message-ID: <105026.rc530973089@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.c696fcdacb04@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.c696fcdacb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530973089
X-GitHub-Login: thefloweringash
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

Most of the prefixed tools from bintools are exposed in corresponding variables in the [bintools setup hook](https://github.com/nixos/nixpkgs/blob/ca14599d3956ed4fbb8a2d8bc7b83357f828846f/pkgs/build-support/bintools-wrapper/setup-hook.sh#L57-L65). Would it be reasonable to do the same for `install_name_tool`?
