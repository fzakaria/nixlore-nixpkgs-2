From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 13 Jan 2022 20:35:59 +0000
Message-ID: <154928.c1012496008@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1012496008
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I highly recommend `stopIfChanged = false`. While the default of `true` is already crappy in most cases, it's even worst for nscd because stc can stop nscd, restart a service, and then only start nscd afterwards, causing the service that is restarted in between to be started without a working nscd. This way we don't need to modify stc
