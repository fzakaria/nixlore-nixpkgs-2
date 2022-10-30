From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Sun, 30 Oct 2022 19:07:10 +0000
Message-ID: <198317.c1296329187@nixpkgs.nixlore.dev>
In-Reply-To: <198317@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#issuecomment-1296329187
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This started as a need to enable or disable groups of machines as remote builders depending on where I am, without having to do a rebuild. It's for convenience and could be used for some other contexts. One can even create a service, like a cron job, that generates config files for software.

Still, why this is specific for `/etc/*.d` directories? It is not like `*.d` directories has a special purpose. If the approach could be generalized maybe this could make this module more interesting, but also it is not that every program use FIFOs as a communication layer (there are different approaches to react to directory events, like `inotify`).

Also, couldn't you use `systemd-tmpfiles` instead to generate the directories? From what you remember you can trigger another service from it, so you don't need to create the directories by hand. But again, this still to be something highly specific for your config.
