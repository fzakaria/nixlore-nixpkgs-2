From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Mon, 07 Mar 2022 22:32:47 +0000
Message-ID: <163009.r901934696@nixpkgs.nixlore.dev>
In-Reply-To: <163009@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#pullrequestreview-901934696
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the systemd service should definitely be hardened somewhat. if it has to run as root we should take reasonable precautions to have bugs in nbd not lead to system-wide data corruption or takeover. for example it would be prudent to add a `DeviceAllow` directive for all the exported device nodes and set `DevicePolicy = closed`. other hardening options will also apply, check `systemd-analyze security nbd-server.service` to see which ones would make sense here.
