From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.timezone fails on master: static timezone can be interactively changed when it shouldn't
Date: Fri, 14 Apr 2023 20:03:25 +0000
Message-ID: <224080.c1509170912@nixpkgs.nixlore.dev>
In-Reply-To: <224080@nixpkgs.nixlore.dev>
References: <224080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224080#issuecomment-1509170912
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a closer look. In case `networking.hostName` is configured to a non-empty string, `/etc/hostname` is a symlink pointing to `/etc/static/hostname` (inside the Nix store).

We need to keep the patch disallowing `hostnamectl hostname --static`, because in case of the symlink being present, systemd simply removes the symlink (which it can, as `/etc` is not read-only, and creates a text file there.
