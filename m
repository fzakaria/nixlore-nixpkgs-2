From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Mon, 30 Aug 2021 04:31:46 +0000
Message-ID: <136104.c908019949@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-908019949
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah. Took me a little while to reset the password I had tried to set so that I can publish it here. I used `teeny3vassar2stipple2bereft`. The salt that mkpasswd generated was `WWnJtJKELmoUU`, resulting in the following hash:

``` sh
:;    mkpasswd -m sha-512
Password:
$6$WWnJtJKELmoUU$DWBEmWnGIeAYCUFFhqrCT1DIkBI1NxRSuO2./FfMrmSRjEwJSFLp44J.RqSYHDn2qf13YLEJbe1RO7OxdfGYk1
```

You can repro that on other systems with `mkpasswd -S WWnJtJKELmoUU -m sha-512`

Generating the same password hash with the python command line above (using the pre-set salt) results in a different hash though:

```sh
:;    nix-shell -p python3 --run "python -c 'import crypt,getpass; print(crypt.crypt(\"teeny3vassar2stipple2bereft\", \"\$6\$WWnJtJKELmoUU\"))'"
$6$WWnJtJKELmoUU$tnVT0Vl.oMEN.dhp/vlmy5clJOwj3k0G36Qu0OcYO0OpB00SiZRjBoJH7/DSYy.E0klnn.maSm7eUjeA/brB7/
```

And given that the python script can generate a password that I can use to log in... I think something is wonky with mkpasswd.
