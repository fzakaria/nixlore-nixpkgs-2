From: "shivak" <shivak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: add option for domain sockets
Date: Wed, 17 May 2023 16:27:51 +0000
Message-ID: <207736.c1551715689@nixpkgs.nixlore.dev>
In-Reply-To: <207736@nixpkgs.nixlore.dev>
References: <207736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207736#issuecomment-1551715689
X-GitHub-Login: shivak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump: this module is still broken when custom socket directories are desired.

This becomes a problem when running two PostgreSQL instances on the same host. In NixOS, this is accomplished by running a container with its own PostgreSQL service enabled. In order to make this instance externally accessible, one bind-mounts a host directory, which must then be configured as the socket directory.
