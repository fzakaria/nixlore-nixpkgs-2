From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Thu, 15 Jun 2023 15:25:23 +0000
Message-ID: <235798.c1593285554@nixpkgs.nixlore.dev>
In-Reply-To: <235798@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#issuecomment-1593285554
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this patch is right.
(I think XDG_DATA_HOME would be better than XDG_CACHE_HOME.)

For example, referring to mecab as a similar package, it seems to be imported into nix as `mecab-ipadic`.
But `mecab-ipadic` is 40MB, whereas this `unidic` is 700MB or more.

Also, since this package can use any path of dictionaries, it may be a good idea to let users download unidic individually.

@SuperSandro2000 san, how should nixpkgs handle data that packages depend on?
When using the downloader provided by the `unidic`, it tries to write data under ${unidic}, so I think following up by patching or something is necessary.
