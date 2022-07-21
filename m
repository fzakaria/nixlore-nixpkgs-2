From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 14:05:45 +0000
Message-ID: <182149.c1191528989@nixpkgs.nixlore.dev>
In-Reply-To: <182149@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#issuecomment-1191528989
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it crashing may not have been the best description of the issue that is being solved. Rather, currently the minecraft-server will get a `SIGTERM` signal to ask to shut down, this is not cleanly handled by the minecraft-server.jar binary and will error out with an error code of `143`. This gets picked up by systemd will complain about that it "crashed". Furthermore, this unclean shutdown procedure may cause your world to not get saved properly, or at worst get corrupted. This is made worse if you add mods, as some only hook into the `/stop` command, and not also the `SIGTERM` trap inside of the java binary.
