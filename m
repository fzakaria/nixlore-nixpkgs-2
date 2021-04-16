From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.3 -> 2.6.5, module fixes
Date: Fri, 16 Apr 2021 12:16:28 +0000
Message-ID: <119596.rc614791559@nixpkgs.nixlore.dev>
In-Reply-To: <119596.rc614754475@nixpkgs.nixlore.dev>
References: <119596@nixpkgs.nixlore.dev> <119596.rc614754475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119596#discussion_r614791559
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
> @@ -430,7 +435,12 @@ GEM
> [...]
>  
>  PLATFORMS
> +  arm64-darwin-20
>    ruby
> +  x86_64-darwin-18
> +  x86_64-darwin-19
> +  x86_64-darwin-20
> +  x86_64-linux

I don't know, but it doesn't seem likely, seeing as it builds fine on aarch64-linux, which isn't even listed. On the other hand, the lock file upgrade doesn't do anything good either - it just causes warnings about mismatched bundler versions, so I'll just revert it.
