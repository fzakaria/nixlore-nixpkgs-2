From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Tue, 10 Oct 2023 17:30:26 +0000
Message-ID: <198668.c1755919749@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1755919749
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least one part of this should be improved with the upcoming NixOS 23.11 which will [have `nix 2.17`](https://github.com/NixOS/nixpkgs/blob/26858d744cc49f58cf15c2ba22a7b2d251d3fb55/pkgs/tools/package-management/nix/default.nix#L216), and [`nix 2.16`](https://nixos.org/manual/nix/stable/release-notes/rl-2.16) had this change:

> Speed-up of downloads from binary caches. The number of parallel downloads (also known as substitutions) has been separated from the [`--max-jobs setting`](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-max-jobs). The new setting is called [`max-substitution-jobs`](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-max-substitution-jobs). The number of parallel downloads is now set to 16 by default (previously, the default was 1 due to the coupling to build jobs).
