From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: fix locale selection
Date: Tue, 28 Sep 2021 11:04:19 +0000
Message-ID: <139701.c929084631@nixpkgs.nixlore.dev>
In-Reply-To: <139701@nixpkgs.nixlore.dev>
References: <139701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139701#issuecomment-929084631
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we should search the locale in *_sources.nix except ca-valencia:

1. Replace `_` with `-`.
2. Check the locale is ca_ES@valencia.
3. If not, search in the source list.
4. If not found, use en-US.

I don't object to merge this PR and improve it later.
