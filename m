From: "marrobHD" <marrobHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Wed, 03 Apr 2024 12:03:13 +0000
Message-ID: <258684.c2034394473@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#issuecomment-2034394473
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can can confirm this does not build.
It's due modification of the `requirements.txt` in the `prevent-update.patch` I created in PR https://github.com/NixOS/nixpkgs/pull/253595.
As we patch out the part which requires the python module `requests`, we also have to remove it in the `requirements.txt`.

------
Result of `nixpkgs-review pr 258684` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages failed to build:

- auto-cpufreq
- auto-cpufreq.dist
