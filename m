From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.crc: init at 4.2.0
Date: Thu, 11 May 2023 16:43:47 +0000
Message-ID: <231156.rc1191447093@nixpkgs.nixlore.dev>
In-Reply-To: <231156.rc1190649227@nixpkgs.nixlore.dev>
References: <231156@nixpkgs.nixlore.dev> <231156.rc1190649227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231156#discussion_r1191447093
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "crc";
> +  version = "4.2.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-W1ElEk1127TSXsEHvaU/32zapdY8dH82CWdBNY9r2j4=";
> +  };

With the `pytestFlagsArray` set,

```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.11, pytest-7.2.1, pluggy-1.0.0
rootdir: /build/source
collected 43 items                                                             

test/integration/test_cli.py ...                                         [  6%]
test/unit/test_crc.py ........................................           [100%]

============================== 43 passed in 0.10s ==============================
Finished executing pytestCheckPhase
```

Tests integration/unit but not benchmark.
