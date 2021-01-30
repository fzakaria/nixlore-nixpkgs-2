From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] libav: mark as insecure
Date: Sat, 30 Jan 2021 17:36:29 +0000
Message-ID: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes https://github.com/NixOS/nixpkgs/issues/90844 and closes https://github.com/NixOS/nixpkgs/issues/90852 and closes https://github.com/NixOS/nixpkgs/issues/90839
I didn't list all vulnerabilities under `knownVulnerabilities`.

###### Consequences of this change
This disables the following packages:
```
7 packages removed:
clickshare-csc1 (†01.07.00.033) keyfinder (†2.2) libav (†0.8.21) libav (†11.12) libav (†12.3) vdr-markad (†2017-03-13) vdr-xineliboutput (†2.2.0)
```
~Is there a way to make ofborg ping their maintainers?~

For those maintainers: Consider switching to ffmpeg.
- [x] for beets cc @doronbehar @lovesegfault @austinbutler @mweinelt (fixed by updating keyfinder-cli, please test)
- [ ] for clickshare-csc1 cc @Yarny0 
- [x] for gerbera cc @ardumont
- [x] for guitarix cc @orivej @magnetophon~ (I don't see any dependency on libav/ffmpeg in other distros and the output of the configurePhase)
- [x] for jabref cc @wamserma (doesn't actually depend on libav/ffmpeg)
- [x] for musly cc @ggPeti (fixed by replacing libav with ffmpeg, please test)
- [x] for oraclejdk @lourkeur @Ma27 (fixed in #111528)
- [x] for signumone-ks cc @WolfangAukang 
- [x] for steam cc @Atemu @tadfisher @abbradar @jonringer @danieldk @bbigras @Flakebi @nyanloutre
- [x] for untrunc cc @erikarvstedt @peti (fixed by making it an alias of untrunc-anthwlock)
- [ ] for vdr-markad and vdr-xineliboutput cc @ck3d
- [x] for zulu cc @fpletz @yaroot

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111330
base-commit: 84d3739ed6893cb9b9e350636d74959cf437fac9
