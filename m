From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.mapAttrs': fix example
Date: Mon, 16 Jan 2023 08:42:02 +0000
Message-ID: <210995.c1383673587@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995#issuecomment-1383673587
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plain `mapAttrs` can't change attribute names, so of course that will give rise to a difference. `nameValuePair` is listed right next to `mapAttrs` in the manual, which itself is right next to `mapAttrs'`. (what's readable/understandable is obviously very subjective too)

`nameValuePair` is how this function (and related ones) are used all across nixpkgs. erasing that from the example may actually *increase* confusion because this very common pattern is no longer reflected in documentation.
