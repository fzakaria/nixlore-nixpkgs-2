From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge ungoogled-chromium back into the chromium expressions?
Date: Thu, 05 Nov 2020 20:58:44 +0000
Message-ID: <102965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102965
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note: This issue is still WIP, please add feedback, your opinion, advantages/disadvantages, etc. Thanks!**

## Issue description

In short: To ensure timely security updates (for a web browser, which is a very security critical component) and to avoid an unnecessary duplication of the Nix expressions for building `ungoogled-chromium` we should integrate it into `chromium` by using conditionals for the `ungoogled-chromium` specific parts. IIRC this was also the initial approach in #76082.

Advantages:
- More timely security updates (since we update Chromium much more timely)
- Less work for the `ungoogled-chromium` maintainer? (I assume since this requires regularly copying the Chromium expressions)
- Security updates will be backported to the stable NixOS release (though we'll probably do so without any additional testing for `ungoogled-chromium`; normally it should be fine if `chromium` is fine and if not users could also use it from the unstable channel).
- Reviewing `ungoogled-chromium` PRs would become easier (currently the diff will also contain changes from Chromium).

Drawbacks:
- Requires twice the amount of build time to test changes. Maybe @danielfullmer could help testing Chromium PRs (apart from the regular updates, which @squalus can likely test, there should be few PRs that change/improve our build expressions) for `ungoogled-chromium` by building it and running a test (we could reuse `nixosTests.chromium`)?
- ~~Could delay Chromium updates in case the `ungoogled-chromium` build fails.~~ I propose adding a new entry for `ungoogled-chromium` to `upstream-info.json` so that we can update them separately if required (e.g. if the `ungoogled-chromium` build fails after major updates or if the ungoogled patches aren't available yet).
- ~~The Nix expressions will become more complex.~~ I don't think that it'll make a huge difference and at least we avoid the code duplication.

cc:
- ungoogled-chromium maintainer @squalus 
- Chromium maintainer @primeos @thefloweringash @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102965
