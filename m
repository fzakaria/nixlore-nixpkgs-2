From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Thu, 05 Oct 2023 09:12:08 +0000
Message-ID: <259056.c1748449669@nixpkgs.nixlore.dev>
In-Reply-To: <259056@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#issuecomment-1748449669
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to mention it, IMO `ProtectSystem=true` provides less isolation than `TemporaryFileSystem=/`, because it bind-mounts all kinds of paths and thus makes them visible to the service. For example all of `/etc` and `/var/lib` are now visible to paperless, before it could only see the things it actually needed.

It was also able to see the whole of the Nix store. Not just what it needed. The bind mounts we had might be less surface than what this option provides but IMO we should either invest in proper composable isolation for services or stick with the systemd facilities. Cargo-culting a list of options from one service to the next will continuously run into these kinds of issues. Permissions should be opt-in and not opt-out :(
