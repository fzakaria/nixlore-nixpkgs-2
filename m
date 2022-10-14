From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Fri, 14 Oct 2022 16:23:26 +0000
Message-ID: <195562.c1279214366@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279214366
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Definitely not a WONTFIX. This also affects https://search.nixos.org. The places to look at are https://github.com/NixOS/nixpkgs/blob/671d37ac35195b6ac1da60e92f57828d598dd472/nixos/lib/make-options-doc/options-to-docbook.xsl#L205 and https://github.com/NixOS/nixos-search/blob/e7ceafb0d4fa3c570bbf06918db75760fba7f384/flake-info/src/data/prettyprint.rs#L68. The logic should adhere to that of [`lib.strings.escapeNixIdentifier`](https://github.com/NixOS/nixpkgs/blob/671d37ac35195b6ac1da60e92f57828d598dd472/lib/strings.nix#L418-L421).

cc @pennae @fricklerhandwerk
