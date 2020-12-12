From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops not installable
Date: Sat, 12 Dec 2020 21:24:52 +0000
Message-ID: <106275.c743891382@nixpkgs.nixlore.dev>
In-Reply-To: <106275@nixpkgs.nixlore.dev>
References: <106275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106275#issuecomment-743891382
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyOpenSSL 20 wants cryptography>=3.2, we have cryptography 3.2.1 (soon 3.3.1), both packages support Python 2.7, but #94852 has pinned cryptography for py2 to 2.9.2 because 3.* emit an unwarranted warning. We will have to either suppress this warning (in part because it breaks tests of dependent projects) and unpin cryptography, or pin pyOpenSSL for py2 to 19.
