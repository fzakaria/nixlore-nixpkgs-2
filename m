From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Sat, 22 Apr 2023 18:47:31 +0000
Message-ID: <227288.c1518727325@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1518727325
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Sat, 22 Apr 2023, maralorn wrote: Maintained Linux packages with build failure * [iphonex] [penguinx] haskellPackages.med-module @thielema
> Its example "animed" depends on packages hps and hcg-minus. Both are deprecated. I can certainly add fixes, but cannot release to Hackage. Can and should I prepare custom fixes and how would I contribute them to Nix? Alternative would be to disable "animed" and only build "unmed2" example. But currently there is only one Cabal flag to build them both or none of them. Alternatively I could disable buildExamples flag, again.

We can apply a patch (e.g. one disabling the deprecated example), especially if we can fetch them from remotes. We are not huge fans of checking in patches into nixpkgs. You can look for examples using `fetchpatch` in `configuration-common.nix`.
I don’t know how much you care about those examples. I would probably suggest just disabling them, but I’ll leave it up to you.
