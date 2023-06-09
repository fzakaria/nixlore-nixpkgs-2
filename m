From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] notmuch: add vim plugin
Date: Fri, 09 Jun 2023 17:03:35 +0000
Message-ID: <104407.rc1224551615@nixpkgs.nixlore.dev>
In-Reply-To: <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev> <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407#discussion_r1224551615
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

How about adding a bit more discoverable argument such as `withRuby`?
