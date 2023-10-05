From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Thu, 05 Oct 2023 07:01:16 +0000
Message-ID: <259056.c1748207431@nixpkgs.nixlore.dev>
In-Reply-To: <259056@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#issuecomment-1748207431
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to mention it, IMO `ProtectSystem=true` provides less isolation than `TemporaryFileSystem=/`, because it bind-mounts all kinds of paths and thus makes them visible to the service. For example all of `/etc` and `/var/lib` are now visible to paperless, before it could only see the things it actually needed.
