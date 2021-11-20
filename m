From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 22:00:18 +0000
Message-ID: <146784.rc753719101@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753719101
X-GitHub-Login: das-g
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

Do we disable "adding `-g`" on all platforms, so that linking is easier on 32bit platform? Or do we disable "adding `-g`" only on 32bit platform, for easier linking there? If the latter (which I assume from the code below), maybe phrase it as:
```suggestion
# On 32bit platform, we disable adding "-g" for easier linking.
```
so that it's clearer, what "on 32bit platform refers to.

Also, is "32bit" just one platform or a category of (potentially or actually) _several_ platforms? If the latter, put it in plural:
```suggestion
# On 32bit platforms, we disable adding "-g" for easier linking.
```
