From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] geckodriver: 0.29.1 -> 0.30.0
Date: Tue, 01 Mar 2022 19:12:14 +0000
Message-ID: <162412.c1055770200@nixpkgs.nixlore.dev>
In-Reply-To: <162412@nixpkgs.nixlore.dev>
References: <162412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162412#issuecomment-1055770200
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there is a DNS-rebinding vulnerability (CVE-2021-4138) allowing arbitrary code execution fixed with this version.
Refs:
* https://github.com/NixOS/nixpkgs/issues/146697
* https://www.openwall.com/lists/oss-security/2022/02/07/3
* https://github.com/mozilla/geckodriver/releases/tag/v0.30.0

---

@drperceptron and @jyooru > are you able to test this does not break anything for r21.11 users?

It seems this is a change from 0.29.x:
> geckodriver restricts connections to local IP addresses. This can interfere
with deployments in which geckodriver is running on a different network node
to the tests e.g. some container or virtual-machine based setups.
