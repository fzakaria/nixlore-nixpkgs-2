From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.4 is out and update.sh is malfunctioning
Date: Wed, 14 Jun 2023 18:22:18 +0000
Message-ID: <237717.c1591775047@nixpkgs.nixlore.dev>
In-Reply-To: <237717@nixpkgs.nixlore.dev>
References: <237717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237717#issuecomment-1591775047
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The part that is not working is that `nix-build -A lemmy-server` fails, and it does that because its looking for `default.nix` in the `nixpkgs/pkgs/servers/web-apps/lemmy` since I am running it from there.

The workaround is to change directory to root of `nixpkgs` directory and run like so: `./pkgs/servers/web-apps/lemmy/update.sh`
This works because `nixpkgs` dir has `default.nix` and it has an attribute `lemmy-server`
