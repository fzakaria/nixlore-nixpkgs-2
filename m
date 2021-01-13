From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Wed, 13 Jan 2021 11:23:57 +0000
Message-ID: <108617.c759385733@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-759385733
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, at least I'm learning a lot by tracking this down. Thanks for staying with me so far! :)

I think I found a fix for this specific issue: AFAICT, the issue really boils down to `slimserver` introducing a new dependency to the [Net::HTTPS::NB CPAN module](https://metacpan.org/pod/Net::HTTPS::NB) (see the [file mentioned above](https://github.com/Logitech/slimserver/blob/7938c061194816970c05fcfdd9607bf359f532ca/CPAN/Net/HTTPS/NB.pm)), which is missing in the nixpkgs build.

I've prepared [a branch](https://github.com/NixOS/nixpkgs/compare/master...mfrischknecht:slimserver-Net-HTTPS-NB?expand=1) where I introduced a new entry for said package and referenced it in `slimserver/default.nix`. With these changes, the plugins setting tab seems to work properly on my Raspberry Pi.

Before I start a PR for this branch, there still are a couple of details to consider:
- Is it okay to just introduce a new entry in `perl-packages.nix`? Must there be someone who's willing to step in as a maintainer for the new entry w.r.t. nixpkgs?
- I found no license statement in the [GitHub repository](https://github.com/olegwtf/p5-Net-HTTPS-NB) of Net::HTTPS::NB. CPAN states its license as `perl_5`. I'm not sure what I'd have to put into `meta.license`.
