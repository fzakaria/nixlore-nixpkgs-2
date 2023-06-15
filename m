From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 21:52:15 +0000
Message-ID: <237610.rc1231568794@nixpkgs.nixlore.dev>
In-Reply-To: <237610.rc1231520860@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.rc1231520860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231568794
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +173,51 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      let
> +        path2Deconstructed = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (path1Deconstructed.root == path2Deconstructed.root) ''
> +          lib.path.hasPrefix: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" with root "${toString path1Deconstructed.root}"
> +              second argument: "${toString path2}" with root "${toString path2Deconstructed.root}"'';

True, though I'd argue that backwards compatibility conventionally only means "If it worked before it should work in the future", a one-way implication, so something not working now doesn't mean it will continue not working in the future.
