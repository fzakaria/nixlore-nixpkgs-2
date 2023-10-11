From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Wed, 11 Oct 2023 17:06:22 +0000
Message-ID: <260484.c1758126008@nixpkgs.nixlore.dev>
In-Reply-To: <260484@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#issuecomment-1758126008
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires `UserNotifications`, which isn't in the x86_64-darwin SDK, but is in 11.0.

However, using 11.0 breaks the `pkgs/by-name` check (because it's `darwin.apple_sdk_11_0.callPackage` instead of just plain `callPackage`). Rock, meet hard place.

@infinisil sorry to bug you with this triviality, but what's the correct solution here?
