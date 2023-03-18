From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Sat, 18 Mar 2023 11:19:36 +0000
Message-ID: <215584.c1474817494@nixpkgs.nixlore.dev>
In-Reply-To: <215584@nixpkgs.nixlore.dev>
References: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584#issuecomment-1474817494
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not fix the issue for me, had to restart libsecret build after a failure (on [518d5f0](https://github.com/NixOS/nixpkgs/commit/518d5f094122e73f001204c57b37c9e4d27fd34f)): https://hydra.armv7l.xyz/build/5230/nixlog/1

~~I haven't seen this issue in `x86_64-linux` since this PR landed and before I was seeing it often in builds.~~

~~This error happens when CPU is busy for too long and tests timeout.~~

~~The solution here was to increase timeout of tests. The flag is a misnomer because actual value ends up being `self.test.timeout`, as you can see at:~~
  - https://github.com/mesonbuild/meson/blob/master/mesonbuild/mtest.py#L1390

~~Using a value avoids the case of when a test binary freezes, the test runner would wait forever.~~
~~But for our case, I suppose, Nix would timeout then.~~

~~It is still possible to disable timeout in general:~~

> To disable timeout in test cases, add timeout: 0 or a negative value to allow infinite duration for the test case to complete.

~~So having this other flag would be necessary, and then timeouts would happen at Nix.~~

~~As you seem to be building `armv7l`, which is usually very slow, being an extreme case of unresponsiveness, it could make sense in such case.~~

~~As I'm not reproducing such level of slowness here. You would have to test it for yourself. And see if solution proposed works as intended.~~

Reference: https://mesonbuild.com/Unit-tests.html

~~
