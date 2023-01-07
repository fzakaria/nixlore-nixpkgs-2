From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Sat, 07 Jan 2023 13:40:08 +0000
Message-ID: <209357.c1374485249@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374485249
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most of the references are stopping things from using it

This only pertains to apps that should run in Nix builders, where `/var` doesn't exist.
It's common for package update scripts to use Unix features that are unavailable in builders, like `/usr/bin/env`.

@prusnak, any ideas how to proceed from here?
