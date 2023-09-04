From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Mon, 04 Sep 2023 16:25:22 +0000
Message-ID: <242098.c1705511743@nixpkgs.nixlore.dev>
In-Reply-To: <242098@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#issuecomment-1705511743
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone sets the value of that variable to something but disables channels, it actually just has no effect.

Yeah. It shouldn't be like that. I almost started explaining that it does have an effect, but that's the entire point of the bug, which I consider it to be.

Though I think it is worth noting that in the case where the bug is fixed in nix, we'll probably still want the NixOS behavior that we currently have.

The difference between the `nix.nixPath` and `nix.settings.nix-path` will matter when you `unset NIX_PATH` in a shell, and I'm sure there's some scripts and shellHooks out there that do it, and possibly even by mistake.

To be honest, applying a fix to both projects seems a bit daunting as we'll have three scenarios to consider, while even a single scenario is already quite confusing. So I'd prefer to focus on making Nix treat its option more sensibly, and come back to this NixOS change later if needed.
