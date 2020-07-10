From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.maxminddb: fix build on macOS
Date: Fri, 10 Jul 2020 04:04:37 +0000
Message-ID: <92793.rc452610854@nixpkgs.nixlore.dev>
In-Reply-To: <92793.patch.a20531399dd2@nixpkgs.nixlore.dev>
References: <92793@nixpkgs.nixlore.dev> <92793.patch.a20531399dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92793#discussion_r452610854
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maxminddb/default.nix b/pkgs/development/python-modules/maxminddb/default.nix
> @@ -10,13 +12,18 @@ buildPythonPackage rec {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f4d28823d9ca23323d113dc7af8db2087aa4f657fafc64ff8f7a8afda871425b";
> +    sha256 = "0ns2f6lgv2ksizzn9z7sazva8yh8na6szirx24yk48yav4iqilpl";

FYI, this is the same hash:

```
# nix to-base32 sha256:f4d28823d9ca23323d113dc7af8db2087aa4f657fafc64ff8f7a8afda871425b
0ns2f6lgv2ksizzn9z7sazva8yh8na6szirx24yk48yav4iqilpl
```

No real need to change it. The reason why base16 is used for python packages is because you can see it on pypi.org: https://pypi.org/project/maxminddb/#copy-hash-modal-35eac021-2bec-4018-aa04-d0e1050eaa09
