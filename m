From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Wed, 12 May 2021 17:29:23 +0000
Message-ID: <122689.c839961052@nixpkgs.nixlore.dev>
In-Reply-To: <122689@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#issuecomment-839961052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree. Should we disable the coverage checks for Linux too then?

Yes, coverage is an upstream metric, we cannot influence or "make work" downstream, so no reason to look at it at all.

Something like this should do it:

```
  postPatch = ''
    sed -i '/--cov/d' setup.cfg
  '';
```
