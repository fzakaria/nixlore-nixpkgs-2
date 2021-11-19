From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix eval with `nix-env -qas`
Date: Fri, 19 Nov 2021 18:02:07 +0000
Message-ID: <146403.c974289205@nixpkgs.nixlore.dev>
In-Reply-To: <146403@nixpkgs.nixlore.dev>
References: <146403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146403#issuecomment-974289205
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, which Nixpkgs commit do you experience the issue on? I just ran this on 19beab130df8584aba4a349 and didn't get the attribute error. (On macOS 10.13.6)

Partial paged output.
```
toonn@terra ~/s/nixpkgs> nix-env -qaPs -f .
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
--S  _0verkill                                                          0verkill
--S  _0x0                                                               0x0-2018
---  _1password                                                         1passwor
--S  _20kly                                                             20kly-1.
--S  _2bwm                                                              2bwm-0.3
--S  go-2fa                                                             2fa-1.2.
--S  _3270font                                                          3270font
--S  _3llo                                                              3llo-0.3
--S  _3mux                                                              3mux-1.1
--S  _4th                                                               4th-3.62
--S  _4ti2                                                              4ti2-1.6
--S  _6tunnel                                                           6tunnel-
--S  _9menu                                                             9menu-un
--S  _9pfs                                                              9pfs-uns
--S  a52dec                                                             a52dec-0
--S  aalib                                                              aalib-1.
---  abbaye-des-morts                                                   abbaye-d
--S  abc-verifier                                                       abc-veri
--S  abcm2ps                                                            abcm2ps-
--S  abcmidi                                                            abcMIDI-
--S  abduco                                                             abduco-2
--S  abella                                                             abella-2
--S  abseil-cpp                                                         abseil-c
--S  acd-cli                                                            acd_cli-
--S  acgtk                                                              acgtk-1.
---  acl2                                                               acl2-8.4
--S  acl2-minimal                                                       acl2-8.4
--S  acme                                                               acme-uns
--S  acpitool                                                           acpitool
--S  acsccid                                                            acsccid-
--S  act                                                                act-0.2.
--S  actdiag                                                            actdiag-
--S  actionlint                                                         actionli
--S  caf                                                                actor-fr
--S  adafruit-ampy                                                      adafruit
--S  adapta-backgrounds                                                 adapta-b
--S  adapta-kde-theme                                                   adapta-k
--S  addOpenGLRunpath                                                   add-open
--S  python39Packages.addic7ed-cli                                      addic7ed
--S  python38Packages.addic7ed-cli                                      addic7ed
--S  adguardhome                                                        adguardh
--S  adlplug                                                            adlplug-
---  adminer                                                            adminer-
--S  adns                                                               adns-1.6
--S  adoptopenjdk-bin                                                   adoptope
---  adoptopenjdk-hotspot-bin-15                                        adoptope
--S  adoptopenjdk-hotspot-bin-16                                        adoptope
---  adoptopenjdk-hotspot-bin-8                                         adoptope
---  adoptopenjdk-jre-bin                                               adoptope
---  adoptopenjdk-jre-hotspot-bin-15                                    adoptope
---  adoptopenjdk-jre-hotspot-bin-16                                    adoptope
---  adoptopenjdk-jre-hotspot-bin-8                                     adoptope
---  adoptopenjdk-jre-openj9-bin-11                                     adoptope
---  adoptopenjdk-jre-openj9-bin-15                                     adoptope
---  adoptopenjdk-jre-openj9-bin-16                                     adoptope
---  adoptopenjdk-jre-openj9-bin-8                                      adoptope
---  adoptopenjdk-openj9-bin-11                                         adoptope
---  adoptopenjdk-openj9-bin-15                                         adoptope
---  adoptopenjdk-openj9-bin-16                                         adoptope
---  adoptopenjdk-openj9-bin-8                                          adoptope
--S  adslib                                                             adslib-u
---  adtool                                                             adtool-1
--S  advancecomp                                                        advancec
--S  gnome.adwaita-icon-theme                                           adwaita-
--S  adwaita-qt                                                         adwaita-
--S  aefs                                                               aefs-0.4
---  aegan                                                              aegan-13
---  aegyptus                                                           aegyptus
--S  aerc                                                               aerc-0.5
--S  aescrypt                                                           aescrypt
--S  aespipe                                                            aespipe-
--S  aewan                                                              aewan-1.
--S  afew                                                               afew-3.0
--S  afflib                                                             afflib-3
--S  afio                                                               afio-2.5
--S  dwarf-fortress-packages.themes.afro-graphics                       afro-gra
--S  aften                                                              aften-0.
--S  afuse                                                              afuse-0.
--S  agate                                                              agate-3.
--S  agave                                                              agave-35
--S  agda-pkg                                                           agda-pkg
--S  agda                                                               agdaWith
--S  postgresql11Packages.age                                           age-0.6.
---  postgresql14Packages.age                                           age-0.6.
---  postgresql13Packages.age                                           age-0.6.
---  postgresql12Packages.age                                           age-0.6.
--S  age                                                                age-1.0.
--S  agebox                                                             agebox-0
--S  agedu                                                              agedu-20
--S  agrep                                                              agrep-3.
--S  aha                                                                aha-0.5.
--S  aiger                                                              aiger-1.
--S  aileron                                                            aileron-
--S  aiodnsbrute                                                        aiodnsbr
--S  air                                                                air-1.27
--S  airsonic                                                           airsonic
--S  airspy                                                             airspy-1
toonn@terra ~/s/nixpkgs> git show
commit 19beab130df8584aba4a34909be10566fa06b150 (HEAD -> master, upstream/master)
Merge: 501e9601af5 12faa4aaf68
Author: Michael Raskin <7c6f434c@mail.ru>
Date:   Mon Nov 15 15:14:29 2021 +0000

    Merge pull request #146104 from markus1189/visidata-2-7
    
    visidata: 2.6.1 -> 2.7
```
