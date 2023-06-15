From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 21:55:31 +0000
Message-ID: <237610.rc1231570782@nixpkgs.nixlore.dev>
In-Reply-To: <237610.rc1231520860@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.rc1231520860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231570782
X-GitHub-Login: roberth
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

> But it's kind of ridiculous, Nixpkgs shouldn't have to ensure forwards compatibility with a potential future Nix version. We can't even test this code here right now without going through hoops!

I kind of agree, but like you, I care too much about the future of `lib`.

The hoops are packaging that branch and using it in `lib/release.nix`. However, that would be irresponsible because of how broken it is. While I am confident that this particular behavior is good, users might adapt their programming to behaviors that are bad. Paths are already confusing to users, so we should discourage all adaptation to path related behaviors that will not be released.
