From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] notmuch: add vim plugin
Date: Fri, 09 Jun 2023 17:02:46 +0000
Message-ID: <104407.rc1224551046@nixpkgs.nixlore.dev>
In-Reply-To: <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev> <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407#discussion_r1224551046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -90,6 +91,8 @@ stdenv.mkDerivation rec {
>  
>    postInstall = stdenv.lib.optionalString withEmacs ''
>      moveToOutput bin/notmuch-emacs-mua $emacs
> +  '' + optionalString withVim ''
> +    make -C vim DESTDIR="$out/share/vim" prefix="" install

Is this path working for you? I am fairly sure that it'd be safer to do the following:

```sh
make -C vim DESTDIR="$out/share/vim-plugins/notmuch" prefix="" install
```

Also for Neovim users, it'd be nice if you'd also add here:

```sh
mkdir -p $out/share/nvim
ln -s $out/share/vim-plugins/notmuch $out/share/nvim/site
```
