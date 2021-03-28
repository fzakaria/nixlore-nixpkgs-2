From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest-agent: fix start service
Date: Sun, 28 Mar 2021 19:22:20 +0000
Message-ID: <110927.c808945876@nixpkgs.nixlore.dev>
In-Reply-To: <110927@nixpkgs.nixlore.dev>
References: <110927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110927#issuecomment-808945876
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've just got bit by qemu-agent not starting, and this patch helped.

As for the approach taken - as far as I know, going with the `--statedir`-esque kind of parameters is a pretty common practice; maybe instead of trying to work-around this issue by patching `qga/main.c` (which seems kinda brittle), we _could_ apply the easy, low-hanging-fruit as in this merge request?
