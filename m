From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avif support to KDE
Date: Sun, 06 Jun 2021 15:36:12 +0000
Message-ID: <125920.c855417941@nixpkgs.nixlore.dev>
In-Reply-To: <125920@nixpkgs.nixlore.dev>
References: <125920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125920#issuecomment-855417941
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've done some experimenting locally, and apparently if I only add libavif it still doesn't recognize avif files. It does create a `kimg_avif.so` file meaning that it successfully created a plugin, but when I try to open avif files using gwenview, it gives an error that it can't open `application/octet-stream` files. If I try to open an heif file however, it shows a different error: it complains that it can't open `image/heif` files. So maybe it has the module, but no clue it can use the module because it doesn't know the mime type.

Also, running `xdg-mime query filetype` returns the correct mime type for jpg and heif files, but does not return the correct mime type for avif files. I've checked and apparently the shared-mime-info package points to the 1.13.1 release from September 2019, but the [patch to add avif was only merged in April 2020](https://gitlab.freedesktop.org/xdg/shared-mime-info/-/merge_requests/72). The most recent release is 2.1 from Dec 31 2020. I suspect that an update of the shared-mime-info package should fix this, but need to test it. cc @mimame maintainer of shared-mime-info.
