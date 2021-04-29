From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Thu, 29 Apr 2021 05:51:26 +0000
Message-ID: <93327.c828957782@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-828957782
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@howdoicomputer This is getting a little off-topic from this issue and I don't want to clutter it up, so we could take it to email? I'm happy to help though, I struggled through this stuff ~6 months ago myself.

Quick answers:

The best documentation for stuff like this is https://nix.dev, specifically https://nix.dev/tutorials/declarative-and-reproducible-developer-environments.html

Those snippets are intended for a `shell.nix` in the directory with your terraform module, so that it'll activate (with direnv) when you cd to that directory.

Sure, you can put just the `(terraform_0_14.withPlugins ...)` bit in your `environment.systemPackages` to get a system-wide default. If you're doing that you might want to put them both in overlays and refer to the overlay packages in shell.nix. Then it's also easier to make sure they end up in the vm image instead of getting fetched on-demand.

Don't use `nix-env` for anything.
