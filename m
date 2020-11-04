From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.empyrical: init at 0.5.5
Date: Wed, 04 Nov 2020 16:03:19 +0000
Message-ID: <102721.rc517453250@nixpkgs.nixlore.dev>
In-Reply-To: <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
References: <102721@nixpkgs.nixlore.dev> <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102721#discussion_r517453250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/empyrical/default.nix b/pkgs/development/python-modules/empyrical/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sed -i 's/    def test_perf_attrib_simple(self):/    @unittest.skip("known to fail")\n    def test_perf_attrib_simple(self):/' empyrical/tests/test_perf_attrib.py
> +  '';
> +  checkInputs = [ parameterized ];
> +  checkPhase = ''
> +    ${python.interpreter} runtests.py
> +  '';
> +
> +  propagatedBuildInputs = [ numpy pandas scipy pandas-datareader ];

Normally this is put before the checkPhase because the build phase is executed before the checkPhase.
