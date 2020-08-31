From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 31 Aug 2020 02:15:10 +0000
Message-ID: <96715.c683514988@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-683514988
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option would be to have an "allowlist" for tests. Something like (not sure if this is the right platform name)

```
doCheck = hostPlatform.system == "x86_64-nixos"
```

Although i'm curious why exactly it fails on non-nixos systems.
