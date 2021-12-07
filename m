From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 12:18:21 +0000
Message-ID: <149342.c987873382@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987873382
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could do that but I don't really see a point in doing so. It's slower and it probably doesn't prevent a lot of restarts.
When the contents are not changed but the store path changes, the reason for this is that one dependency of `writeTextFile` changed. When one of these happens (it's just `runCommand`) it's extremely likely that systemd would get restarted anyway because systemd itself changed.
