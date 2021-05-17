From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Mon, 17 May 2021 10:04:54 +0000
Message-ID: <122287.rc633400438@nixpkgs.nixlore.dev>
In-Reply-To: <122287.rc633218480@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev> <122287.rc633218480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#discussion_r633400438
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18825,11 +18825,7 @@ in
>  
>    mailman-web = with python3.pkgs; toPythonApplication mailman-web;
>  
> -  mastodon = callPackage ../servers/mastodon {
> -    # With nodejs v14 the streaming endpoint breaks. Need migrate to uWebSockets.js or similar.
> -    # https://github.com/tootsuite/mastodon/issues/15184
> -    nodejs-slim = nodejs-slim-12_x;

Yeah I thought about that too. I'd still rather leave the node version unspecified as

- Mastodon only specifies a minimum version in their [readme](https://github.com/tootsuite/mastodon/blob/main/README.md), not a maximum version.
- That'd be one more line of code that would need to be maintained.

The old override was due to specific problems with NodeJS 14. I'd rather wait until the next specific problem with a Node version arises before pinning it again.
