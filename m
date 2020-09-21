From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dino: Enable on macOS/Darwin
Date: Mon, 21 Sep 2020 21:03:30 +0000
Message-ID: <98418.rc492344718@nixpkgs.nixlore.dev>
In-Reply-To: <98418.patch.433503323e61@nixpkgs.nixlore.dev>
References: <98418@nixpkgs.nixlore.dev> <98418.patch.433503323e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98418#discussion_r492344718
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -60,23 +60,39 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    meta = with stdenv.lib; {
>      description = "Modern Jabber/XMPP Client using GTK/Vala";
>      homepage = "https://github.com/dino/dino";
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    platforms = [ platforms.linux platforms.darwin ];

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
