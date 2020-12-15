From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Tue, 15 Dec 2020 07:35:02 +0000
Message-ID: <106767.c745111443@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-745111443
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm lost as to what there difference between containers.<name>.nixpkgs.* and containers.<name>.pkgs is supposed to be

The difference is a bit subtle and may have been unintended when `containers.<name>.pkgs` was first added.
The nub is `nixpkgs/nixos/lib/eval-config.nix`, which is a function that takes your system configuration and outputs the final system. It does not only affect how the system is built, but also the content of the packages and modules because `eval-config.nix` does imports relative to its path (ie `../modules/module-list.nix`).

> I want to run a container that uses 19.09 packages, exclusively, on a 20.09 host, I would originally use containers.<name>.nixpkgs.pkgs to import "path/to/19.09/nixpkgs" {}, and the new containers.<name>.pkgs (or .nixpkgs) is a replacement that would use a path instead of an import?

Yes, but the second option is not really a replacement: in the first case you would get a system with 19.09 packages but 20.09 NixOS modules and standard library (`lib`), from the host machine. In the second case, everything would be from 19.09.
