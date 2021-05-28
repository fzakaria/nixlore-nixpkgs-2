From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 5.7.1 -> 5.7.2
Date: Fri, 28 May 2021 16:54:58 +0000
Message-ID: <124516.c850547332@nixpkgs.nixlore.dev>
In-Reply-To: <124516@nixpkgs.nixlore.dev>
References: <124516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124516#issuecomment-850547332
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to get this merged rather soonish as this fixes a CVE https://nvd.nist.gov/vuln/detail/CVE-2020-36326 with a score of 9.8 and as the update is from May 12, 2021. Also the issue brought up https://github.com/NixOS/nixpkgs/pull/124517#issuecomment-848997533 is at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/wordpress.nix#L70 (which is not dependent on this update) and I also checked that the generated file is fine. This also makes sense to me because:
`tr -dc a-zA-Z0-9 </dev/urandom | head -c 64`
the `head` command only accepts the first 64 bytes as input and then finishes executing. But then the `tr` command has a broken output so it shows the mentioned error. But the written data is fine as that is the responsibility of `head` which executed properly.
