From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 17:14:41 +0000
Message-ID: <102675.rc517502980@nixpkgs.nixlore.dev>
In-Reply-To: <102675.patch.cd2cd7469582@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.patch.cd2cd7469582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517502980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "aa8ee45daec5c55328446bad7202ab8f799ab0ce"; # No tags on repo
> +    sha256 = "1mxa5q41cb0k4lkibs0d4lzh1w6kmhhdrsm0w0r1m3s80m05ffmw";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  checkPhase = "python tests/cPyparsing_test.py";

for pypy and alternative interpreters
```suggestion
  checkPhase = "${python.interpreter} tests/cPyparsing_test.py";
```
