From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add .redist flag for licenses and auto-build all redist packages
Date: Fri, 11 Sep 2020 16:29:31 +0000
Message-ID: <97789.c691194274@nixpkgs.nixlore.dev>
In-Reply-To: <97789@nixpkgs.nixlore.dev>
References: <97789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97789#issuecomment-691194274
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The required changes for hydra builds are still missing.

```
nixpkgs.config = {
  allowUnfree = true;
  allowUnfreePredicate = (x: if x ? meta.license.redist then x.meta.license.redist else false);
};
```

Not sure if I should make an option like `allowUnfreeRedistributableOnly = true;` that would enable only unfree redist = true packages.

Or make `allowRedistibutable = true;` which which would enable redist = true packages regardless of license..
