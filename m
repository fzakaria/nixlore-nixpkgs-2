From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 08 Oct 2020 07:08:02 +0000
Message-ID: <93450.c705377376@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-705377376
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofBorg eval fails:
> undefined variable 'serverName' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-2/nixos/modules/services/misc/mediatomb.nix:264:33

Thanks and sorry, I was sleeping...

I don't understand why I don't reproduce this... When running either the build
or the tests locally (because I did run them ;) [1]

It's not clear to me why `{name}` evals but `{serverName}` does not. I have
added a `{cfg.serverName}` and pushed as a tryout.


[1] Then again, I don't understand either why I have the following error locally
(fairly recent) and this does not show up in the output build in the first
place:

```
error: Alias spidermonkey is still in all-packages.nix
(use '--show-trace' to show detailed location information)
```

To work around this ^ (which i know is not so great ¯\_(ツ)_/¯), I have locally
removed `spidermonkey` from the `buildInputs` from the `mediatomb` derivation
itself (and then build and tests are no longer blocked).
