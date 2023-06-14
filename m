From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Wed, 14 Jun 2023 19:59:37 +0000
Message-ID: <228984.c1591891697@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1591891697
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so after a bit of debugging, I think I found the source of the two issues encountered here:

- For the `TypeError: Invalid Version`:

~~This is an upstream issue, as they expect `sass --version` to return the raw version, without any extraneous text.~~

~~But our dart sass returns `1.63.3 compiled with dart2js 3.0.4`.~~

~~This can be patched:~~

We can use `dart-sass`, like @wegank is currently doing.

- For the issue of `Could not find data file templates/styles.citations.html`

This is because our Pandoc is too old: the `styles.citations.html` was added for the 3.0 version: https://github.com/jgm/pandoc-templates/commit/6436be8597e8c6f8bf1588dbf7d537947ef95369

But Pandoc is kinda stuck right now, unfortunately...: https://github.com/NixOS/nixpkgs/issues/221165
