From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/boot: fix intermittent biosUsb failure
Date: Sun, 08 May 2022 13:42:42 +0000
Message-ID: <172059.r965442016@nixpkgs.nixlore.dev>
In-Reply-To: <172059@nixpkgs.nixlore.dev>
References: <172059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059#pullrequestreview-965442016
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm OK with this workaround, since testing the seabios/qemu integration is not the goal of this test.

We mainly looked at #170803 when we found out it's likely the TSC timer that triggers the problem, but indeed it's possible that the other problems have the same origin - I'm OK with closing those now and re-opening when it turns out problems remain.

I haven't tested that disabling TSC with this seabios configuration option indeed works around the issue.

Reviewed-by: raboof <raboof@users.noreply.github.com>
