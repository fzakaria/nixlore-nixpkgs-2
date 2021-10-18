From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Mon, 18 Oct 2021 05:06:18 +0000
Message-ID: <140325.c945368382@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#issuecomment-945368382
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized another cool thing about this - consider a case where you have multiple independent causes for breakage:

```nix
{
  meta.broken = lib.optionalString enableA ''
    feature A not supported!
  '' + lib.optionalString enableB ''
    feature B not supported!
  '';
}
```

This will tell you all the reasons a package is broken at the same time, nice!

```
feature A not supported!
feature B not supported!
```

No need to inspect a potentially complicated boolean expression to figure out why meta.broken is evaluating to `true`.
