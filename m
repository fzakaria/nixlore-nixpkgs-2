From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Tue, 01 Nov 2022 01:48:40 +0000
Message-ID: <198068.rc1010003194@nixpkgs.nixlore.dev>
In-Reply-To: <198068.rc1009856537@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev> <198068.rc1009856537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#discussion_r1010003194
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client-qt.nix b/pkgs/applications/networking/instant-messengers/jami/client-qt.nix
> @@ -21,7 +21,7 @@
>  , qtsvg
>  , qtwebengine
>  , qtwebchannel
> -, withWebengine ? false
> +, withWebengine ? true

I added this option and set it to false because qtwebengine failed to built in hydra and I don't want to force every user to rebuild it. Since qtwebengine builds in hydra now we can enable it by default.
