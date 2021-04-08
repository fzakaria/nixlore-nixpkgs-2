From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/spacenavd: run as user service
Date: Thu, 08 Apr 2021 19:39:07 +0000
Message-ID: <118617.c816107095@nixpkgs.nixlore.dev>
In-Reply-To: <118617@nixpkgs.nixlore.dev>
References: <118617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118617#issuecomment-816107095
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huuh, yeah, this won't work editing files in the nix store, and running as setuid root isn't even required on user services.

The module does not generate any config in the nix store currently (it just uses the defaults).
When running a user service, you obviously wouldn't need setuid root, but then you would need a user writable location for the config file (e.g. `~/.config/spnavrc`) and both spacenavd and spnavcfg would need to be patched accordingly.
