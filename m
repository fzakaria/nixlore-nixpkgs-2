From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.optparse-applicative: Fix for compgen error
Date: Thu, 15 Oct 2020 07:49:01 +0000
Message-ID: <100515.c708968131@nixpkgs.nixlore.dev>
In-Reply-To: <100515@nixpkgs.nixlore.dev>
References: <100515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100515#issuecomment-708968131
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered this while working on the new Hercules CI CLI which is isn't packaged yet.
It turns out that not so many commands use `bashCompleter`, which is the offending function. For example, `stack` implements its own path completion.
I did find `atsfmt` which is packaged but doesn't have

    PATH=$(nix-build --expr 'let pkgs = import ./. {}; in pkgs.haskell.lib.generateOptparseApplicativeCompletion "atsfmt" pkgs.haskellPackages.ats-format')/bin:$PATH
    PATH=$(nix-build '<nixpkgs>' -A bash)/bin:$PATH
    source <(atsfmt --bash-completion-script $(which atsfmt))

I now realize that I didn't have to call `generateOptparseApplicativeCompletion` because that only affects `nix-env -i` and `environment.systemPackages` etc. Oh well.
