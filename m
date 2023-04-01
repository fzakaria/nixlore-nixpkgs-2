From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Sat, 01 Apr 2023 16:09:18 +0000
Message-ID: <222155.rc1155137024@nixpkgs.nixlore.dev>
In-Reply-To: <222155.rc1144103382@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.rc1144103382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1155137024
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix

Indeed it shouldn't matter much. You can pass `--impure` to override the pure behavior, but I don't think we should support any of the environment variables if that causes more complexity or effort. Users should pass any overrides and such in their expressions, and not through the environment, because most likely it affects more code than they wish for.
