From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-snmp-exporter: 0.22.0 -> 0.25.0
Date: Sun, 14 Jan 2024 18:20:31 +0000
Message-ID: <251882.c1891024342@nixpkgs.nixlore.dev>
In-Reply-To: <251882@nixpkgs.nixlore.dev>
References: <251882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251882#issuecomment-1891024342
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm a bit confused here as well, thank you for asking @LeSuisse.

Looking at the [dependencies of the exporter version currently in nixpkgs](https://github.com/prometheus/snmp_exporter/blob/v0.22.0/go.sum#L45-L46) I see exporter-toolkit at version 0.10.0 and I don't quite follow how it's supposed to be affected by https://nvd.nist.gov/vuln/detail/CVE-2022-46146.
According to upstream, the issue [is supposed to be fixed with version 0.8.2 ](https://github.com/advisories/GHSA-7rg2-cxvp-9p7p) of the toolkit, and that was pulled in here https://github.com/prometheus/snmp_exporter/commit/7dea13b9cf1293e1e9f7faf0511b3d7eed22195c.

Although https://security.gentoo.org/glsa/202401-15 shows that versions <0.24.1 are vulnerable, which I guess is based on this comment: https://bugs.gentoo.org/883649#c1

@mweinelt do you have some additional insights?
