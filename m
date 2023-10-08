From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Sun, 08 Oct 2023 21:20:38 +0000
Message-ID: <258328.r1663602397@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#pullrequestreview-1663602397
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You shouldn't `throw` unless there is no alternative in the new packaging scheme, I think?

So, you'd do:
```nix
{
  hipcc = rocmPackages.hipcc;
}
```

But if something is now gone, or the replacement is meaningfully different, then you'd throw:

```nix
{
  hip-amd = throw "... in favor of 'rocmPackages.clr'";
}
```
