From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Sat, 20 Aug 2022 11:51:08 +0000
Message-ID: <187550.c1221300691@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1221300691
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-22.05 (currently 00e376e3f3c22d991052dfeaf154c42b09deeb29), I count:
- 8 packages using `mistune` (mirage, giara, nbconvert, m2r, lektor, schema-salad, mrkd, karton-dashboard) (plus the version of m2r from github rather than pypi)
- 3 packages using `mistune_2_0` (present, md2gemini, hyperkitty)

(0 packages use `mistune_0_8` directly)

It seems like 2.0 _is_ a significant change https://github.com/lepture/mistune/issues/290, unfortunately. Best I can tell, the vulnerability is a ReDoS, and hence probably not severe enough to justify the breakage of upgrading mistune for everyone (though you could make the argument that with a CVSS of 9.8, it's upgrade-the-world-right-now serious! how the hell anyone labelled a ReDoS as having confidentiality impact, I will never know).

Though frankly I'm not sure whether mistune 0.8.4 is actually vulnerable in the first place; the regex that was changed in the fix https://github.com/lepture/mistune/commit/a6d43215132fe4f3d93f8d7e90ba83b16a0838b2 was added after v0.8.4's release (in https://github.com/lepture/mistune/commit/ca1e7b506850f4e488823fc7338b49a8f9852718). I am not able to tell with confidence whether the original regex is also vulnerable.
