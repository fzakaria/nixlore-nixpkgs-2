From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neofetch returns the wrong icon theme
Date: Fri, 13 Aug 2021 18:58:22 +0000
Message-ID: <108903.c898659741@nixpkgs.nixlore.dev>
In-Reply-To: <108903@nixpkgs.nixlore.dev>
References: <108903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108903#issuecomment-898659741
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is caused by Neofetch overriding the `GIO_EXTRA_MODULES` environment variable in the code at https://github.com/dylanaraps/neofetch/blob/547acd8d55b2e6b6c5b4f164756dbd336b72c4a4/neofetch#L49. This seems to have been done to fix some issue with gsettings someone else had at dylanaraps/neofetch#949.

I've made a PR upstream to resolve the issue (see dylanaraps/neofetch#1873).
