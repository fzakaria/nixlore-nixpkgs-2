From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skip builds on manual download for several packages
Date: Thu, 22 Sep 2022 17:46:32 +0000
Message-ID: <192463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192463
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goal is to avoid this (for all versions of every package on list):
  ![image](https://user-images.githubusercontent.com/5861043/191822960-3754f3ba-a860-412b-9379-8c1c08485f15.png)

Notice how many of these packages are listed in large builds: 
* https://github.com/NixOS/nixpkgs/pull/192233#issuecomment-1255694474

---

Pending:
* **Confirm setting hydraPlatforms to `[]` has intended effect in nixpkgs-review results.**
  * Some conflicting listings of packages that have hydraPlatforms set has been [observed](https://github.com/NixOS/nixpkgs/pull/192233#issuecomment-1255694474) in nixpkgs-review results. Such as: `obs-ndi`, `pixinsight`
      * Is setting hydraPlatforms a faulty solution to trying to hide manual builds from results?
        * @Mic92 Thoughts?
          * https://github.com/Mic92/nixpkgs-review/issues/63

superherointj:
> I seek advice on how to solve requireFile noise issue in nixpkgs-review results.
> I naively thought that by setting meta.hydraPlatforms to [] for each package would solve issue, but I'm uncertain of that behavior. (if you could confirm that would be nice.)

Mic92:
> That's a tricky one
> Because it's not the derivation itself that fails but any dependency to that.
> I think what could work is to mark requireFile by something as broken
> So that eval would fail of this.
> I think ofborg could even do this so it does not even show up in the eval cache

---

Skip builds (at hydra/nixpkgs-review) on manual download for:

* cisco-packet-tracer
* citrix-workspace
* cov-build
* everspace
* fpga/lattice-diamond
* iaca
* ib-tws
* javacard-devkit
* kdbplus
* kinect-audio-setup
* koboredux
* mathematica
* oraclejdk
* planetaryannihilation
* sm64ex
* snapdragon-profiler
* sqldeveloper
* tensorrt
* ue4
* vessel
* wolfram-engine
* worldofgoo
* wtk

Pending:
* airwave requires `vstsdk368_08_11_2017_build_121.zip`
* ib-controller

Notes:

* Would be great if we could automatically skip builds at hydra/nixpkgs-review when requireFile is used.
  * But I don't have a solution for that. Maybe @Mic92 ?

* In case the effectiveness of setting `hydraPlatforms = [];` is confirmed:
  * Ideally the procedure of adding hydraPlatforms when `requireFile` is used should be documented.
    * But this PR is just disabling hydra builds for a list of packages.

* Related:
  * https://github.com/Mic92/nixpkgs-review/issues/138
  * https://github.com/Mic92/nixpkgs-review/issues/63

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192463
base-commit: a22f7345336c7bbb785d3525c6760c5391c3171f
