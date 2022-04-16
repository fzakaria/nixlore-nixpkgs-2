From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to finalize on riscv64 build
Date: Sat, 16 Apr 2022 00:39:09 +0000
Message-ID: <168829.c1100485780@nixpkgs.nixlore.dev>
In-Reply-To: <168829@nixpkgs.nixlore.dev>
References: <168829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168829#issuecomment-1100485780
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! It was in ``modules/services/logging/logrotate.nix`` after all!
Specifically, ``configFile.checkPhase`` where it calls ``pkgs.coreutils`` and ``pkgs.logrotate/sbin/logrotate`` may fail as well!
