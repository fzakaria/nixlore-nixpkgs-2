From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 09:29:04 +0000
Message-ID: <253203.c1801405605@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1801405605
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, with the arrival of AM2R 1.6, the executable is switching to 64 bit, meaning that `am2r-run` needs to be tweaked. (After https://github.com/AM2R-Community-Developers/AM2RLauncher/pull/59 is merged)

```
  am2r-run = buildFHSEnv {
    name = "am2r-run";

    # 64 bit is for AM2R 1.6 and later.
    # 32 bit is for older versions and mods based on it.
    multiArch = true;
```
