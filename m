From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 11 Oct 2023 00:33:11 +0000
Message-ID: <251527.c1756516509@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#issuecomment-1756516509
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read through the diff again and I suspect this can be removed (it was needed before because of the bundled libraries of a different architecture):

```nix
  # Output contains static libraries for different arm cpus
  # and stripping could mess up these so only strip the compiler
  stripDebugList = [ "bin" ];
```

...but maybe it's a good idea to just get this merged and do follow-up changes in separate PRs?
