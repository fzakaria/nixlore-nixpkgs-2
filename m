From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Sun, 07 Nov 2021 12:10:34 +0000
Message-ID: <144627.c962599280@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-962599280
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the future, is there a way to sign up for emails when a package I maintain fails to build in hydra?

It should be not that hard to program.

Hydra has [threads/package statuses](https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.ghc.x86_64-linux#tabs-status) It even can be just be scrapped/parsed from HTML form. 
And an [API, which description information is scattered in documentation](https://hydra.nixos.org/build/157495504/download/1/hydra/notifications.html)
[`Hydra-API` library in Haskell](https://github.com/triloxy/hydra-api).
Hydra has a [plugin system](https://github.com/NixOS/hydra/tree/master/src/lib/Hydra/Plugin)
It is mainly in Perl. But relatively readable. In the past I know there somewhere was an explicit separate source code of the API provided
[Posts the status of the build this thing](https://github.com/NixOS/hydra/blob/master/src/lib/Hydra/Event/BuildFinished.pm)

& it has Prometheus integration, so Hydra API is compatible with Prometheus API, which can also be (tried) to retrieve info through Prometheus API way.

If web address hook to retrieve status - exists (and form of them found), or made provided & documented - it would be easy to setup for free even [IFTTT](https://ifttt.com/) - it has webhook support & so here you go - automate any action on return status through IFTTT, email, IM or Android notification, whatever one wants.
