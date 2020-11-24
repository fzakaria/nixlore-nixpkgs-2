From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.empyrical: init at 0.5.5
Date: Tue, 24 Nov 2020 23:27:16 +0000
Message-ID: <102721.rc530001647@nixpkgs.nixlore.dev>
In-Reply-To: <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
References: <102721@nixpkgs.nixlore.dev> <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102721#discussion_r530001647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/empyrical/default.nix b/pkgs/development/python-modules/empyrical/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace empyrical/tests/test_perf_attrib.py --replace \
> +    "    def test_perf_attrib_simple(self):" \
> +    '    @unittest.skip("known to fail")
> +        def test_perf_attrib_simple(self):'
> +  '';
> +
> +  propagatedBuildInputs = [ numpy pandas scipy pandas-datareader ];

```suggestion
  propagatedBuildInputs = [ numpy pandas pandas-datareader scipy ];
```
