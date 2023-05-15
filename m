From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent import of json and toml files
Date: Mon, 15 May 2023 08:29:41 +0000
Message-ID: <231885.c1547417396@nixpkgs.nixlore.dev>
In-Reply-To: <231885@nixpkgs.nixlore.dev>
References: <231885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231885#issuecomment-1547417396
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems very reasonable by itself — that's actually how Nickel does it —, but I'd be wary of changing the behaviour of Nix on that front.

It would technically be a breaking change (`import ./foo.json` is currently valid and will treat the content of `foo.json` as Nix code) and might be more confusing than helpful given the current language semantics.


EDIT: Didn't see @roberth's comment before posting that and the fact that it had been moved to nixpkgs. Having this in Nixpkgs would make a lot of sense and stay in line with the idea of keeping as much as possible outside of Nix itself
