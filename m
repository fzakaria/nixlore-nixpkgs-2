From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Sun, 18 Jun 2023 14:49:56 +0000
Message-ID: <225748.c1596174224@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1596174224
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be fixed with just `unshareIpc = false`, but why was this security stuff turned on by default?
As far as I understand, the `buildFHSUserEnv` was never meant to provide isolation/security, it's just about running pre-compiled software on NixOS. This assumption should not have changed when moving from plain chroot to bubblewrap, which is essentially an implementation detail.
