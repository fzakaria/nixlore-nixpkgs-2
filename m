From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Sat, 22 Apr 2023 18:24:31 +0000
Message-ID: <227288.c1518722175@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1518722175
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sat, 22 Apr 2023, maralorn wrote:

>     Maintained Linux packages with build failure
>
>  *  [📱❌] [🐧❌] haskellPackages.audacity @thielema

hackage-packages.nix lacks libraryHaskellDepends for optparse-applicative 
and soxlib. These are activated in the Cabal file conditionally, depending 
on the buildExamples flag.

>  *  [📱❌] [🐧❌] haskellPackages.spreadsheet @thielema

Relaxed version bounds on optparse-applicative and shell-utility at 
Hackage.

>  *  [📱❗] [🐧❗] haskellPackages.cutter @thielema
>  *  [📱❗] [🐧❗] haskellPackages.mbox-utility @thielema

They fail because of their dependency on `spreadsheet`.
