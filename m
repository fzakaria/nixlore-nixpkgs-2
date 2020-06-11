From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ExtUtilsPkgConfig is broken on master
Date: Thu, 11 Jun 2020 19:10:17 +0000
Message-ID: <90084.c642875837@nixpkgs.nixlore.dev>
In-Reply-To: <90084@nixpkgs.nixlore.dev>
References: <90084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90084#issuecomment-642875837
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting showed this to be broken by c71ab32a678a98ce1ec069956bc55d6ea606f55c:

```
git bisect start
# good: [84264ef0f01ea909020995d05b9f71428660f699] gitAndTools.git-absorb: 0.6.2 -> 0.6.3
git bisect good 84264ef0f01ea909020995d05b9f71428660f699
# bad: [23eabcc562883bc75fe95f306ccae4463e75a03c] Merge pull request #90101 from flokli/gitlab-13.0.6
git bisect bad 23eabcc562883bc75fe95f306ccae4463e75a03c
# good: [879202bf3747e69868065973bc6ad5bc4620bfb3] Merge pull request #89905 from r-ryantm/auto-update/cargo-watch
git bisect good 879202bf3747e69868065973bc6ad5bc4620bfb3
# bad: [a5f5d020c69c22ddc6be48123ef4d30fd262c403] Merge branch 'staging-next'
git bisect bad a5f5d020c69c22ddc6be48123ef4d30fd262c403
# bad: [b0a313e5a9d3bb01ad13ac5ae03f0fc4128c9eb0] Merge pull request #87493 from r-ryantm/auto-update/serd
git bisect bad b0a313e5a9d3bb01ad13ac5ae03f0fc4128c9eb0
# bad: [d87dec9f7712cd84266281d482462df809a22178] Merge pull request #87548 from r-ryantm/auto-update/vim
git bisect bad d87dec9f7712cd84266281d482462df809a22178
# bad: [ee8cfe4bf3319e4eb30ab3be6bf890f615f89453] treewide: pkg-config has `targetPrefix`
git bisect bad ee8cfe4bf3319e4eb30ab3be6bf890f615f89453
# good: [58d0719bddfdd24afa4031aef50085fc26818ffe] wavpack: 5.2.0 -> 5.3.0
git bisect good 58d0719bddfdd24afa4031aef50085fc26818ffe
# good: [bf60834d6dfa41a87f357f48f74a56b718860be8] Merge pull request #87748 from Gaelan/nss-arm-fix
git bisect good bf60834d6dfa41a87f357f48f74a56b718860be8
# good: [27edd9efb3cea58629091778fcbf1c3ca994f075] cross/tests: Use `crossPkgs.runCommand` so we have `strictDeps`
git bisect good 27edd9efb3cea58629091778fcbf1c3ca994f075
# bad: [c71ab32a678a98ce1ec069956bc55d6ea606f55c] pkg-config-wrapper: Init
git bisect bad c71ab32a678a98ce1ec069956bc55d6ea606f55c
# first bad commit: [c71ab32a678a98ce1ec069956bc55d6ea606f55c] pkg-config-wrapper: Init
```

@Ericson2314, can you take a look?
