From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Wed, 06 Jul 2022 01:02:27 +0000
Message-ID: <178052.c1175652560@nixpkgs.nixlore.dev>
In-Reply-To: <178052@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#issuecomment-1175652560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I've been having issues with the module 'actix-rt' raising a "Too many open files" error during `cargo test`.
This only seems to happen when I run `nix-build` as root on my server.
Running it with my normal user made it pass */shrug*.
*(Even though nix builds as `nixbld1`, it seems to inherit the ulimits of the initiating user?)*

I decided to keep the separate webui package simply because there is a precedent for polaris-web receiving minor bugfixes without there being any version bumps in polaris.
This approach allows us to decouple their versions.

I commit now "fixup" commits for the sake of review, to be squashed when rebasing.

I also now added a nixos test for the nixos module.
