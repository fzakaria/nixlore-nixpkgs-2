From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CPAN: 2.28 -> 2.29
Date: Sat, 29 Jan 2022 16:21:29 +0000
Message-ID: <157176.r866981311@nixpkgs.nixlore.dev>
In-Reply-To: <157176@nixpkgs.nixlore.dev>
References: <157176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157176#pullrequestreview-866981311
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

But note that CPAN 2.28 is also included with perl 5.34.0, I suggest also mitigating this problem in a patch against `perl534` that:

- Removes mirror-list, as mirrors are deprecated anyway
- Defaults to https://www.cpan.org as the source, which mitigates the signature verification problem.

I can look into patching this in. A patch is also required for `perlPackages.Appcpanminus`.
