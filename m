From: "jspaalan" <jspaalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Wed, 14 Jul 2021 07:33:37 +0000
Message-ID: <126141.c879666206@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-879666206
X-GitHub-Login: jspaalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would really help if someone posts a log using `nixos-instal -vvv`

@domenkozar I did a re-install on a new VMware machine using the latest minimal ISO nixos-minimal-21.05.1471.a7512bb64b1-x86_64-linux and reproduced the issue with nixos-install -vvv flag on.

Please find the install log files in this attached zip file. There are two files:
1. nixos-install-phase1-fails-to-mailcap-2.1.52.log is the first run of nixos-install -vvv which fails with "getting attributes of path '/nix/store/rya2s79k5ncqbas09rwhq43lrbr4s3m0-mailcap-2.1.52': No such file or directory". After this failure, I manually removed the .lock file of the mailcap-2.1.52 in /mnt/nix/store and re-ran nixos-install -vvv
2. nixos-install-phase2-finishes-ok.log is the log output of the second run, during which the installation finished OK

[2021-07-14-nixos-install-log-with-mailcap-2.1.52-no-such-file-error.zip](https://github.com/NixOS/nixpkgs/files/6814287/2021-07-14-nixos-install-log-with-mailcap-2.1.52-no-such-file-error.zip)
