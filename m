From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Mon, 18 Oct 2021 09:44:38 +0000
Message-ID: <141076.c945593166@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-945593166
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Networking in waydroid is broken if firewall enabled in nixos, adding interface to trusted list seems to fix it. 

`networking.firewall.trustedInterfaces = [ "waydroid0" ];`

Also there is missing `getent` package in PATH of [waydroid-net.sh](https://github.com/NixOS/nixpkgs/blob/073fe478e1ba748731d537bd38eac0969f503143/pkgs/os-specific/linux/waydroid/default.nix#L39) that breaks networking too.
