From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dhall out-of-date 1.39.0 -> 1.40.1
Date: Thu, 26 Aug 2021 01:37:31 +0000
Message-ID: <135519.c906006195@nixpkgs.nixlore.dev>
In-Reply-To: <135519@nixpkgs.nixlore.dev>
References: <135519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135519#issuecomment-906006195
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to the above, the Haskell infrastructure in Nixpkgs also has a derivation for the latest version of a package if it is newer than the version in Stackage.

For example, on the current `haskell-updates` branch at faa97c56dc4, you can see that we have a `haskellPackages.dhall_1_40_0` derivation:

```console
$ nix eval -f ./. haskellPackages.dhall_1_40_0.version
"1.40.0"
```

This will get replaced with `dhall_1_40_1` the next time we update the hackage snapshot on the `haskell-updates` branch (which happens on PRs like https://github.com/NixOS/nixpkgs/pull/135453).

I'll go ahead and close this since this update will probably happen in the next `haskell-updates` PR.  But @toastal, please feel free to ask any questions about the process either here or in the `haskell-updates` PRs.
