From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 13 Mar 2021 14:40:34 +0000
Message-ID: <106599.c798459547@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-798459547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now GR 3.9 is here :).

I think there's not much left to do here - It would be great if some users will make sure basic functionality is working with GR3.9 and the gnuradio packages which currently compile only with GR3.8. This can be tested with e.g:

```nix
  gnuradioEnv = gnuradio3_8.override {
    extraPackages = lib.attrVals [
      "osmosdr" "rds" "limesdr"
    ] gnuradio3_8Packages;
  };
```

Checking that GR and all new packages introduced here also work on Darwin would be great, but shouldn't block this from getting merged IMO.

The packages interface has improved since the last reviews and it can be changed in the future if a change to the interface will be required.
