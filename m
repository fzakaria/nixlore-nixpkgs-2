From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PAM service fixups for plasma5 and sddm
Date: Fri, 03 Mar 2023 13:26:10 +0000
Message-ID: <217578.c1453531440@nixpkgs.nixlore.dev>
In-Reply-To: <217578@nixpkgs.nixlore.dev>
References: <217578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217578#issuecomment-1453531440
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's automatically enabled via [fprintAuth](https://github.com/NixOS/nixpkgs/blob/fcb7bdf46213eac1a9cb573d2737620e93e46bfb/nixos/modules/security/pam.nix#L155) option which defaults to `config.services.fprintd.enable` and then used later to form pan config. So basically enabling `services.fprintd` enables it everywhere. That's why I had to disable it for modules that don't work correctly with fingerprint scanner.
