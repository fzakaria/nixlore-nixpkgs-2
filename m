From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cimg,gmic,gmic-qt: 3.2.1 -> 3.2.2
Date: Tue, 21 Mar 2023 19:29:04 +0000
Message-ID: <221713.c1478466967@nixpkgs.nixlore.dev>
In-Reply-To: <221713@nixpkgs.nixlore.dev>
References: <221713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221713#issuecomment-1478466967
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this might not be backportable. `gmic-qt-krita` was removed upstream in 3.2.0 so this actually would be a breaking change against 22.11

Do you think you could just use `gmic` from nixos-unstable until 23.05 @Zahrun?

Edit: It could technically be repackaged from https://github.com/amyspark/gmic but I'm still not sure this is comfortable for backport. Perhaps we can just backport the `cimg_use_mutex` bit to 3.1.6 and vendor the patch in nixpkgs (it should be really small)?
