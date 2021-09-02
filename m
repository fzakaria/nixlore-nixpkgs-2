From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pythonPackages.zc_buildout: 2.13.4 -> 3.0.0b2
Date: Thu, 02 Sep 2021 18:31:10 +0000
Message-ID: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade necessary because `setuptools` was upgraded to 54.2.0 and current `buildout` does not work with setuptools >52, see issue: https://github.com/buildout/buildout/issues/543

This is affecting downstream packages like [martian](https://pypi.org/project/martian/). See #136516 

---

On fixing tests:

My effort to fix `zc_buildout` tests failed. Because `zc_buildout` depends on `zope_zc_zdaemonrecipe` which depends on `zc.recipe.egg` which is broken!

7 python packages were ported in the process.
* Upstream all 6 *working* packages? [They are here in this PR.]
  * zope_bobo: init 2.4.0
  * zope_bobodoctestumentation: init 2.2.0
  * check-python-versions: init 0.18.1
  * coverage-python-version: init 0.2.0
  * types-pyyaml: init 5.4.10
  * zope_zc_recipe_deployment: init 1.3.0

* `zope_zc_zdaemonrecipe` is broken. Upstream to mark it as broken? (I wouldn't have wasted time if I knew it was broken.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136491
base-commit: ecd1d6745d4b1c7e58109b048b9633763bb22fb0
