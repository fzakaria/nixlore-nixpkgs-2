From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 06:10:43 +0000
Message-ID: <196818.rc1000180349@nixpkgs.nixlore.dev>
In-Reply-To: <196818.rc999966850@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev> <196818.rc999966850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#discussion_r1000180349
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
> @@ -10,14 +10,35 @@
> [...]
> +      # it can’t be used because some packages define reader macros in their
> +      # defsystems, e.g. Alexandria. Those can’t be portably read.
> +      runCommand "source" {} ''
> +        mkdir -pv $out
> +        cp -r ${src}/* $out
> +        find $out -name "${asd}.asd" | while read f; do
> +          temp=$(mktemp)
> +          awk '(/^$/ || /^[^ \t]/){f=0} (!/^\(asdf:defsystem [#:'"'"'"]*${system}"?$/ && /^\(asdf:defsystem/){f=1} !f{ print $0 }' "$f" > "$temp"

Yes, stdenv provides it.
