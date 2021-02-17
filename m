From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Wed, 17 Feb 2021 21:41:44 +0000
Message-ID: <112441.c780873122@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441#issuecomment-780873122
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, this change doesn't make `makewhatis` look anywhere else. It just will not ignore files you explicitly point it to anymore.

I. e. without it, you run `makewhatis /usr/local/share/man` and it will ignore certain man pages which have been installed into that directory using homebrew because they have been installed with homebrew. This is potentially confusing (you need to explicitly add a flag to see the warnings related to it) and behavior which can not be enabled at run time.
