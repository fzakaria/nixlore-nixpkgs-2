From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Sun, 17 Sep 2023 00:27:56 +0000
Message-ID: <254807.c1722351771@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1722351771
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yu-re-ka I'm still not sure if I understand the new changes well enough: Is `boot.swraid.enable` a compulsory option in the `configuration.nix` file, starting from `23.11`? Because most general users don't want this enabled by default, right? So, naturally, wouldn't it make sense to false as the default value, so as to not use raid, and also avoid the warning?

No, it's not a compulsory option. It's just enabled by default if your `system.stateVersion` is _older_ than `23.11`. If it's `23.11` or higher, then it's disabled by default.

The PR that resolves this issue makes it so that the warning only shows if `boot.swraid` was enabled explicitly (and some minimal configuration for `mdadm.conf` is missing).

If your configuration's `boot.swraid` is enabled by default (because your `system.stateVersion` is older than `23.11`), you can explicitly disable it _if_ you are sure that your system doesn't require it.
