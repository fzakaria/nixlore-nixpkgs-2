From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 17:17:54 +0000
Message-ID: <123948.rc637428461@nixpkgs.nixlore.dev>
In-Reply-To: <123948.rc637409177@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.rc637409177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637428461
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0aqq9zil6h7kxsg3v2008nr6lv47qvcsash8qzmi1xh6r4x606zy";
> +  };
> +
> +  buildInputs = [ipykernel] ++ lib.optional isPy27 [mock pytest];
> +  propagatedBuildInputs = [ipykernel];
> +
> +  # Tests hang, so disable

Not sure, I see several errors and then no more output:

```
writing manifest file 'metakernel.egg-info/SOURCES.txt'
running build_ext
magic (unittest.loader._FailedTest) ... ERROR
process_metakernel (unittest.loader._FailedTest) ... ERROR
parser (unittest.loader._FailedTest) ... ERROR
_metakernel (unittest.loader._FailedTest) ... ERROR
```
