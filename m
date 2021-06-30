From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 10:55:48 +0000
Message-ID: <128698.c871300599@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#issuecomment-871300599
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this solution seems strictly speaking worse, because it turns a potential failure due to a bug (not sure what's going on in #126141) into a guaranteed OOM if the configuration doesn't fit into RAM. Seems better to fix the bug than work around it.

It also makes the installation slower, because it builds the configuration in one store and then needs to copy it over.
