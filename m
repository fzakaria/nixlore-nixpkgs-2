From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: pass additional python libraries to testScript
Date: Tue, 10 May 2022 12:06:55 +0000
Message-ID: <172325.c1122303166@nixpkgs.nixlore.dev>
In-Reply-To: <172325@nixpkgs.nixlore.dev>
References: <172325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172325#issuecomment-1122303166
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

yes, it totally makes sense to make this configurable.

I think it could be done like this:

- the test-driver derivation could be made an overridable package
- the `makeTest` function in https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing-python.nix could take the test-driver out of those packages

this way one could override the python interpreter package with some `python3.withPackages ...` selection and make the `makeTest` function use that. Does this sound sensible to you?
