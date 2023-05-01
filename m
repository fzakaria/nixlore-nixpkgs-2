From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 01 May 2023 07:46:31 +0000
Message-ID: <227230.c1529448056@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1529448056
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you having the issue with platformio itself or also with esphome ?

After some further investigation, it seems that platformio itself is a fhsEnv:
```
  platformio = if stdenv.isLinux then platformioPackages.platformio-chrootenv else platformioPackages.platformio-core;
```
and platformio-chrootenv is a fhsEnv that has pip installed, so it should be fine.

I think that in my case, the issue is with esphome. It's using platformio as a dependency, but I don't think it uses the fhsEnv.
It uses `lib.makeBinPath [ platformio esptool_3 git ]` but that only modifies sys.path in a python wrapper, so that doesn't use the fhsEnv.

Usually it works because we set `ESPHOME_USE_SUBPROCESS ''`, but in this case, platformio itself calls a subprocess.

In the end I think this might be a esphome issue...
@globin @lheckemann @mweinelt
