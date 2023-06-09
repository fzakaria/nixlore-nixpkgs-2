From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] notmuch: add vim plugin
Date: Fri, 09 Jun 2023 17:11:42 +0000
Message-ID: <104407.rc1224557892@nixpkgs.nixlore.dev>
In-Reply-To: <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev> <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407#discussion_r1224557892
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -93,6 +93,16 @@ stdenv.mkDerivation rec {
>      moveToOutput bin/notmuch-emacs-mua $emacs
>    '' + optionalString withVim ''
>      make -C vim DESTDIR="$out/share/vim" prefix="" install
> +  '' + optionalString (!isNull ruby) ''
> +    make -C bindings/ruby install DESTDIR="" prefix="$out" install
> +    # This is very specific, see pkgs/development/interpreters/ruby/default.nix
> +    mkdir -p $out/nix-support
> +    cat > $out/nix-support/setup-hook <<EOF

Could you explain a bit more how does this work? Perhaps you can alternatively patch `notmuch.vim` to use a ruby interpreter that has the bindings from `bindings/ruby`.
