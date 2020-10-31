From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Sat, 31 Oct 2020 12:38:52 +0000
Message-ID: <99004.c719928323@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-719928323
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't silence the output of `npm run build` - it's interesting IMO.

As far as I can tell there is no way to get a useful log without getting progress spam in the way, and any redirects just shut down all logging:

```
> iosevka@3.7.1 build /build/Iosevka-3.7.1
> verda -f verdafile.js "--jCmd=2" "--verbosity=6" "ttf::iosevka"
⢀⠀ ● Note Invalidating build journal due to self-tracking.
⡀⠀  | CPU:000% - RAM:000%⡀⠀ Complete 04 - Executing 2 - Pending 59 (06%) | CPU:000% - RAM:000%⠄⠀ Complete 004 - Executing 0 - Pending 110 (03%) | CPU:000% - RAM:000%⢂⠀ Complete 059 - Executing 2 - Pending 109 (34%) | CPU:000% - RAM:000%⡂⠀ Complete 062 - Executing 2 - Pending 161 (27%) | CPU:000% - RAM:000%⠅⠀ Complete 063 - Executing 0 - Pending 167 (27%) | CPU:000% - RAM:000%♦ node ./node_modules/patel/bin/patel-c --strict font-src/kits/boole-kit.ptl -o
⢃⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:000% - RAM:000%♦ node ./node_modules/patel/bin/patel-c --strict font-src/kits/spiro-kit.ptl -o
⢃⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:000% - RAM:000%⢃⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:000% - RAM:000%⡃⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:000% - RAM:000%⠍⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:000% - RAM:000%⢋⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:051% - RAM:053%⡋⠀ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:051% - RAM:054%⠍⠁ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:051% - RAM:054%⢋⠁ Complete 068 - Executing 2 - Pending 199 (25%) | CPU:051% - RAM:054%♦ node ./node_modules/patel/bin/patel-c --strict font-src/meta/aesthetics.ptl
^C
```

Even if I reduce verbosity, it'll keep saving the progress bar updates for printing later.

```
> iosevka@3.7.1 build /build/Iosevka-3.7.1
> verda -f verdafile.js "--jCmd=2" "--verbosity=5" "ttf::iosevka"

⢀⠀ ● Note Invalidating build journal due to self-tracking.
```
When that build finished, it produced 7200 lines of the following:
![Progress bar spam after build](https://user-images.githubusercontent.com/1904165/97779350-2ebcd300-1b5c-11eb-9789-accd614f50ae.png)
