From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: Optimise performance
Date: Sat, 26 Dec 2020 17:48:39 +0000
Message-ID: <106172.c751379374@nixpkgs.nixlore.dev>
In-Reply-To: <106172@nixpkgs.nixlore.dev>
References: <106172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106172#issuecomment-751379374
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break negative patterns in some way. With this commit there are no files included where as in the parent commit the files are included as expected.

```nix
src = pkgs.nix-gitignore.gitignoreSource [
	"*"
	"!Gemfile*"
] ./.;
```

Since this is just a performance optimization should we revert now and debug later?
