From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 26 Oct 2023 19:40:59 +0000
Message-ID: <257525.c1781789702@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1781789702
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would much prefer to see the clevis tests sharing code in `installer.nix` instead of being its own duplicated thing. Factoring the installer test into simpler parts can be left as future work.

@ElvishJerricco I agree that we should factor some code from the installer to be reused by the clevis tests. However, I think putting our tests in the `installer.nix` file would create even more bloat (adding support for TPM, adding a tang VM to be started in only specific cases, networking configuration etc). 
If you agree, I'd like to get the breaking changes merged before the feature freeze and @camillemndn and me would be glad to propose a follow-up PR before the release to abstract the logic of `installer.nix` and use it in several files in order to test `clevis`, different storages, and the `nixos-*` tools.
