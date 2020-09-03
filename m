From: "jperras" <jperras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Thu, 03 Sep 2020 16:09:45 +0000
Message-ID: <96976.rc483095093@nixpkgs.nixlore.dev>
In-Reply-To: <96976.rc483066011@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.rc483066011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r483095093
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "wbolster";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
> +  };
> +
> +  checkInputs = [ pytestCheckHook black ];

Interesting - I previously did have a `propagatedBuildInputs = [ black ];`, and subsequently verified that the binary worked by running `echo "    if True: print('hi')" | ./result/bin/black-macchiato`, which yielded the expected result.

That line must have been mistakenly removed during one of my changes and I then didn't run the resulting binary. My apologies. Fixing.
