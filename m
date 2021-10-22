From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Fri, 22 Oct 2021 11:07:52 +0000
Message-ID: <142560.c949525170@nixpkgs.nixlore.dev>
In-Reply-To: <142560@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#issuecomment-949525170
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to resolve a deadlock when shutting down a test while the QEMU process is hanging (which it seems to be doing consistently on Hydra, and not anywhere else I've tested). Also a few assorted cleanups to ensure we can't get deadlocked receiving outputs from a command.
