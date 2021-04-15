From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 15 Apr 2021 02:42:41 +0000
Message-ID: <105026.c820016000@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-820016000
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easy way to get started from scratch on an M1 computer is to run the regular installer which will install x86_64-darwin under rosetta. Then make sure that nix knows which platforms are supported, with the following in `/etc/nix/nix.conf`:
```
extra-platforms = x86_64-darwin aarch64-darwin
```

For testing individual packages, switching to the branch and evaluating with `localSystem = "aarch64-darwin"` should be sufficient.

For testing that this branch does what it says it does, and doesn't break x86_64-darwin, I've been using this test: https://gist.github.com/thefloweringash/62d7b3f3e71cdc97c92fdcd320a492ad. I was waiting for the dependent pull requests to settle, so I haven't run it in a while. I also just noticed that I was ignoring the bootstrap tools internal test, so that will likely fail on cross and aarch64-darwin.
