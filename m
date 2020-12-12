From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Sat, 12 Dec 2020 22:34:58 +0000
Message-ID: <90065.c743914819@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-743914819
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, common-config could have `mkDefault` mapped over it, so the result is as if it were written as
```
{
  IKCONFIG = mkDefault yes;
  IKCONFIG_PROC = mkDefault yes;
  …
}
```
rather than `mkDefault` over the whole set as in `mkDefault { IKCONFIG = yes; IKCONFIG_PROC = yes; }` — that way only the individual settings will be overridden, rather than having a single setting completely disable common-config. I still prefer only using mkDefault for ones that we know need to be overridden elsewhere in nixpkgs though: using a different value than what nixpkgs usually would should be a conscious decision on the user's behalf.
