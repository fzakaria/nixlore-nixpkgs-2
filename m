From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Thu, 01 Jun 2023 04:37:49 +0000
Message-ID: <234754.c1571325363@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1571325363
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle:
> _Oh wait, the last release was March 2022. That worries me further then, because I'm sure there have been other vulnerabilities since then._

I think most of the [~recent openexr CVEs](https://nvd.nist.gov/vuln/search/results?form_type=Advanced&results_type=overview&query=openexr&search_type=all&isCpeNameSearch=false&cpe_vendor=cpe%3A%2F%3Aopenexr&cpe_product=cpe%3A%2F%3Aopenexr%3Aopenexr&cpe_version=cpe%3A%2F%3Aopenexr%3Aopenexr%3A2.5.7)  have been fixed in openexr 2.5.x with PRs https://github.com/AcademySoftwareFoundation/openexr/commit/4212416433a230334cef0ac122cb8d722746035d and  https://github.com/AcademySoftwareFoundation/openexr/pull/1040.

The only fixes I found missing from openexr 2.5.x are CVE-2021-3933 and CVE-2021-26945.

This PR is an attempt to patch CVE-2021-3933 in nixpkgs. As you wrote, CVE-2021-3933 has not been patched upstream in 2.5.x branch, so we might also not want to backport this fix in nixpkgs `openexr_2`. I'm fine either way, but wanted to raise this PR since I could not find any earlier discussion about  CVE-2021-3933 in nixpkgs.

The upstream fix for CVE-2021-26945 is in PR https://github.com/AcademySoftwareFoundation/openexr/pull/930, which I think, does not apply to `openexr_2`.
