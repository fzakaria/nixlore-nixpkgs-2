From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 22 Jul 2021 13:32:48 +0000
Message-ID: <130263.rc674798895@nixpkgs.nixlore.dev>
In-Reply-To: <130263.rc670399334@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.rc670399334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r674798895
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -275,6 +278,8 @@ let
>            jobs.haskellPackages.hopenssl
>            jobs.haskellPackages.hsemail
>            jobs.haskellPackages.hsyslog
> +          # simple regression test for agda which is updated via haskellPackages
> +          jobs.nixosTests.agda

Removed from mergeable. One caveat is that the agda packages won't show up in the `maintained` job (which only checks `haskellPackages`). `hydra-report.hs` however should ping the maintainers if I'm not mistaken.
