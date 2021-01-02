From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sat, 02 Jan 2021 04:07:16 +0000
Message-ID: <107784.rc550840189@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r550840189
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -97,31 +130,16 @@ let
> [...]
> -            ]}"
> -
> -          for f in $(find $out -type f -perm -0100); do
> -            patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$f" || true
> -            patchelf --set-rpath   "$rpath"                                    "$f" || true
> -
> -            if ldd "$f" | fgrep 'not found'; then echo "in file $f"; fi
> -          done

can you add a note to the commit message clarifying that this was replaced by autoPatchelfHook?
