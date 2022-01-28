From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Fri, 28 Jan 2022 10:15:39 +0000
Message-ID: <156858.c1024072110@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1024072110
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this. This just creates unnecessary divergence between desktop and non-desktop NixOS systems. Having NixOS systems without polkit essentially forks NixOS, requiring us to build various packages (like systemd) in multiple variants, doubling the test matrix (e.g, IIRC mounting USB sticks via udisks also goes through polkit, which is something that should keep working even in non-desktop configurations), and making documentation more complex (since a lot of things now have to be documented differently for polkit and non-polkit systems). 

Part of making a Linux distribution is making choices, and for NixOS one of those choices is that we use polkit, just like we use systemd, dbus, etc. I'm actually in favor of removing (or hiding) the `security.polkit.enable` option.
