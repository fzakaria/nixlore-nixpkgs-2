From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `hostPlatform.system` in `nixos-generate-config`
Date: Sun, 11 Jun 2023 14:48:04 +0000
Message-ID: <228133.c1586193645@nixpkgs.nixlore.dev>
In-Reply-To: <228133@nixpkgs.nixlore.dev>
References: <228133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228133#issuecomment-1586193645
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies. This causes `nixpkgs.hostPlatform` to be set to the system type where the installer image was built instead of the system type where `nixos-generate-config` was run. Therefore, on a fresh install, nixpkgs is evaluated for the wrong system and the install fails.

I'm not sure whether reverting this commit is the right option or if there's a better source to fill in this field in a hard-coded manner.
