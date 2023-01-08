From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:02:23 +0000
Message-ID: <208712.c1374938111@nixpkgs.nixlore.dev>
In-Reply-To: <208712@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#issuecomment-1374938111
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illdefined if you are still using Cloudlog I'd appreciate any feedback on this :)

My Cloudlog instance is unfortunately not running on NixOS (yet) and I have very little experience with PHP services on NixOS in general.

There are however two things I noticed:

Secrets are passed through the store. I don’t think that there is a canonical way to pass secrets outside the Nix store, but in the modules I have written so far I used [`replace-secret`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/replace-secret) to put the secrets into the configuration during service initialisation: <https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/akkoma.nix#L180>

When writing `database.php` the various options are not properly escaped. `lib.escape ["'" "\\"]` should do the trick for [single‐quoted string literals](https://www.php.net/manual/en/language.types.string.php#language.types.string.syntax.single).
