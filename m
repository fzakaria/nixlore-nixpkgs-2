From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-prctl
Date: Wed, 07 Jun 2023 12:26:18 +0000
Message-ID: <236443.c1580713460@nixpkgs.nixlore.dev>
In-Reply-To: <236443@nixpkgs.nixlore.dev>
References: <236443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236443#issuecomment-1580713460
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 

This fixes it. Is it the right solution?

```
patchPhase = ''
    substituteInPlace test_prctl.py --replace 'sys.version[0:3]' '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'
  '';
```
