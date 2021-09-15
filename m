From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 06:26:32 +0000
Message-ID: <127790.c919736651@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-919736651
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favour of keeping packages around if they're not available upstream anymore, and hydra shouldn't test them either. We could keep the entry and mark it somehow as deprecated (or use meta.broken?) so it doesn't build.

Fair enough, keeping orphaned packages isn't a great plan. I think tracking removed packages in default.nix would be a lot trickier though, with a lot of parsing of `default.nix` to decide which packages need to be marked as broken and which packages can just be forgotten about because they never touched `default.nix`. We might as well just automatically find lines in `default.nix` and remove them using a very careful regex.
