From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Sat, 08 May 2021 14:15:03 +0000
Message-ID: <122140.c835380299@nixpkgs.nixlore.dev>
In-Reply-To: <122140@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#issuecomment-835380299
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough, I only changed it because of:
> 
> > Result of `nixpkgs-review pr 122140` at [65f9557](https://github.com/NixOS/nixpkgs/commit/65f955730e97014b08dbdd52f8a7189853a3e8f0) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package built successfully:
> > 1 suggestion:
> 
> I can force-push a new one without the license change for now, if that'd be better.

Sounds good! We can change the license as soon as the linked upstream issue is resolved.

By the way, since we are fetching the source from GitHub, I suggest that we use fetchFromGitHub to fetch the source files:
```
  src = fetchFromGitHub {
    owner = "RPCS3";
    repo = "rpcs3";
    rev = "v${majorVersion}";
    fetchSubmodules = true;
    sha256 = "qceUt3TnzqpK+Ur5DrQ1/g97RJGdynISAcuVJ0KD1Nk=";
  };
```
