From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 07:12:40 +0000
Message-ID: <258345.c1741986068@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1741986068
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh but I see, the additional issue is that with our very broad `networking.useDHCP = true` network configuration, it's *going* to time out if there are multiple interfaces and not all are connected (which is quite common). So yes, I agree that we should:

1. Remove the dependency from `multi-user.target` (a *very crude* stopgap is to add the dependency back in `test-instrumentation.nix` so that all VMs have it again; and we can start fixing them all in a followup PR).
2. Enable `anyInterface` by default when using `networking.useDHCP` and remove the `RequireForOnline=no` bit.
