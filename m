From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Sun, 15 Sep 2024 02:39:50 +0000
Message-ID: <208037.c2351314959@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-2351314959
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change may break a lot of folks using some form of impermanence with ZFS as often that is done via e.g. `postDeviceCommands = "zfs rollback zroot@blank"`, but after this change, the pool is not yet imported, so the rollback fails.

At a minimum, I think we need a release notes entry for this as it’s a breaking change for anyone whose config expects the pool to be imported in `postDeviceCommands`.
