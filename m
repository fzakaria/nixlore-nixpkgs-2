From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sat, 16 Sep 2023 07:53:56 +0000
Message-ID: <255080.rc1327922741@nixpkgs.nixlore.dev>
In-Reply-To: <255080.rc1327875203@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.rc1327875203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1327922741
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "coolbho3k";
> +    repo = "manuf";
> +    rev = "${version}";
> +    sha256 = "sha256-3CFs3aqwE8rZPwU1QBqAGxNHT5jg7ymG12yBD56gTNI=";
> +  };
> +
> +  # Tests appeared to be broken
> +  doCheck = false;

While executing test via nix build I get
```
Traceback (most recent call last):
  File "/build/source/manuf/manuf.py", line 278, in _get_mac_int
    return int(mac_str, 16) << self._bits_left(mac_str)
ValueError: invalid literal for int() with base 16: 'test'
```
Which is most likely due to an incorrect way of launching tests, and can be fixed.

But even if it is fixed, there are still test that fail in general https://github.com/coolbho3k/manuf/actions. Update functionality seem to be broken, and is not required due to the nix way of updating packages. Of course, it is possible to patch tests, removing the broken one. But I thought nix test will be sufficient in that case, since this package is quite simple.

I have extended comment why the tests has been turned off, but you think it is important to get them working, I can try doing that.
