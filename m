From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Sun, 17 Oct 2021 14:39:53 +0000
Message-ID: <140168.c945137176@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-945137176
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a blocking issue regarding `binutils`, there are 4 CVEs affecting binutils 2.35.1 ( https://repology.org/project/binutils/cves?version=2.35.1):

- https://nvd.nist.gov/vuln/detail/CVE-2020-35448 (Low)
- https://nvd.nist.gov/vuln/detail/CVE-2021-3487 (Medium)
- https://nvd.nist.gov/vuln/detail/CVE-2021-20284 (Medium)
- https://nvd.nist.gov/vuln/detail/CVE-2021-20294 (High)

As per conversations on `binutils: 2.35.1 -> 2.37` (#134917) there is some non-trivial work required to update binutils to 2.37 however there is some conversation of the need to either patch or update. An intermediary step could be to update `binutils: 2.35.1 -> 2.35.2` since only 1 of the medium previous CVEs apply to that version and it should be easier to do before the freeze for `21.11`.
