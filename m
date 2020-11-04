From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.empyrical: init at 0.5.5
Date: Wed, 04 Nov 2020 16:39:22 +0000
Message-ID: <102721.rc517479027@nixpkgs.nixlore.dev>
In-Reply-To: <102721.rc517452710@nixpkgs.nixlore.dev>
References: <102721@nixpkgs.nixlore.dev> <102721.rc517452710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102721#discussion_r517479027
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/empyrical/default.nix b/pkgs/development/python-modules/empyrical/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1cjplgh7kqqkav1l42r91h1s575xjv68s8awxyf5749wg1jwkfja";
> +  };
> +
> +  # one test is known to fail: https://github.com/quantopian/empyrical/issues/131
> +  patchPhase = ''
> +    sed -i 's/    def test_perf_attrib_simple(self):/    @unittest.skip("known to fail")\n    def test_perf_attrib_simple(self):/' empyrical/tests/test_perf_attrib.py

I'd love to, but that's the simplest I could think of unfortunately... The tests are using a custom script, so `pytestCheckHook` and `pytestFlagsArray` won't help, so I'm patching the test file and disable the failing test with `@unittest.skip`. Any suggestion is welcome!
