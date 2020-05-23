From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] enlightenment.enlightenment: 0.23.1 -> 0.24.0, cleanup and fixes
Date: Sat, 23 May 2020 16:21:10 +0000
Message-ID: <88603.c633087002@nixpkgs.nixlore.dev>
In-Reply-To: <88603@nixpkgs.nixlore.dev>
References: <88603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88603#issuecomment-633087002
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that there's only one setuid executable, I suggest fixing #87678 by removing `enlightenment.suid-exes.patch` and manually setting `security.wrappers` in the module rather than using the [existing import-from-derivation](https://github.com/NixOS/nixpkgs/blob/3676aedae0b3312d9db1132bc619e786e8bd7849/nixos/modules/services/x11/desktop-managers/enlightenment.nix#L66). Although the the test doesn't block the channel, there's no reason to unnecessarily prevent it from being able to run on Hydra, and building packages during NixOS system configuration evaluation should generally be avoided where possible.
