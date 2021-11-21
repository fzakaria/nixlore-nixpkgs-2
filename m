From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sun, 21 Nov 2021 04:13:54 +0000
Message-ID: <146784.rc753744493@nixpkgs.nixlore.dev>
In-Reply-To: <146784.rc753719101@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.rc753719101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753744493
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -71,6 +73,9 @@
>  # > the experience of Firefox users, you won't have any issues using the
>  # > official branding.
>  , enableOfficialBranding ? true
> +
> +# We disable adding "-g" for easier linking on 32bit platform.

About 32bit platforms, I notice that we actually mark `firefox` broken when buildPlatform is 32bit, in,
https://github.com/NixOS/nixpkgs/blob/07534dee7f45a9945123e7bd1580b6c22bb4cdc5/pkgs/applications/networking/browsers/firefox/packages.nix#L22

Maybe we could remove these special cases in `common.nix`, but I'm not sure about testing 32bit builds. So I just keep them currently.
