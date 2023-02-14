From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Tue, 14 Feb 2023 17:25:26 +0000
Message-ID: <215244.c1430113202@nixpkgs.nixlore.dev>
In-Reply-To: <215244@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#issuecomment-1430113202
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

Basically, they deploy their "beta" in production and "stable" is only meant to be used in environments with very specific needs. So yeah, their naming is pretty misleading. Version updates are allowed on the stable branch, as long as they're not breaking, so we can focus on updating the version in `master` and backporting it to stable if nothing breaks. If a discourse version has obvious breaking changes or changes that would require user action on upgrade, it should not go into stable and we would have to keep the versions in `master` and `release-xx.xx` separate. This hasn't happened yet, though, and I doubt it will be a frequent occurrence.

The `mini-portile2` issue only happened because of a bug (https://github.com/rubygems/rubygems/issues/6231) in the bundler version on the stable branch, which made the `update.py` script's workaround for a bug in bundix (https://github.com/nix-community/bundix/issues/88) ineffective. Basically, bundix gets confused by the different platform-specific packages and picks the wrong one. To work around this, the `update.py` script removes all platforms but the `ruby` platform, which is the one we want. However, due to the bundler bug, the lock file wasn't actually updated to remove the platforms. Since this is fixed in the bundler version on `master`, the workaround works as intended again.
