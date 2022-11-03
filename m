From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to conditionally install packages for macOS >= 12?
Date: Thu, 03 Nov 2022 12:18:52 +0000
Message-ID: <197237.c1302017697@nixpkgs.nixlore.dev>
In-Reply-To: <197237@nixpkgs.nixlore.dev>
References: <197237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197237#issuecomment-1302017697
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be done using IFD:

```nix
  lib.versionAtLeast (builtins.readFile (runCommand "" {} "uname -r > $out")) "21"
```

where 21 comes from [here](https://en.wikipedia.org/wiki/Darwin_(operating_system)#Darwin_20_onwards).
