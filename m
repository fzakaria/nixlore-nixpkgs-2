From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 22:04:55 +0000
Message-ID: <109178.c759065435@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759065435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any wrapper that doesn't automagically set `platforms`

buildGoModule sets this.

We have 71 packages setting this out of 879. I am pretty sure not any random person will use exactly this package.

```
rg buildGoModule -C 1000 | grep platforms.unix | wc -l
71

rg buildGoModule | wc -l
879
```

Also if someone starts a new package they should probably take an example from the contribution guide or that fits their usecase and not convert buildGoModule to mkDerivation.
