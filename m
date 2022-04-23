From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Sat, 23 Apr 2022 07:22:13 +0000
Message-ID: <168650.c1107409686@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107409686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this.  I just wonder about `aarch64-darwin`, as currently we're cross-compiling the bootstrap tools (as you can see in [release.nix](https://github.com/NixOS/nixpkgs/blob/79d81ff4a8/pkgs/top-level/release.nix#L168)), but this attribute builds them natively.  

This difference might be confusing.  Still, maybe we'd better switch to the native approach here as well (soon-ish), in which case I think we could leave this PR simple as-is, and the difference would disappear.  But darwin is not my topic; I guess /cc @NixOS/darwin-maintainers?
