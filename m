From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: ldns-1.7.1: 2 advisories [7.5]
Date: Fri, 18 Feb 2022 15:28:42 +0000
Message-ID: <160664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160664
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ldns&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ldns+in%3Apath&type=Code)

* [ ] [CVE-2020-19861](https://nvd.nist.gov/vuln/detail/CVE-2020-19861) CVSSv3=7.5 (nixos-21.11)
* [ ] [CVE-2020-19860](https://nvd.nist.gov/vuln/detail/CVE-2020-19860) CVSSv3=6.5 (nixos-21.11)

## CVE details

### CVE-2020-19861

When a zone file in ldns 1.7.1 is parsed, the function ldns_nsec3_salt_data is too trusted for the length value obtained from the zone file. When the memcpy is copied, the 0xfe - ldns_rdf_size(salt_rdf) byte data can be copied, causing heap overflow information leakage.

### CVE-2020-19860

When ldns version 1.7.1 verifies a zone file, the ldns_rr_new_frm_str_internal function has a heap out of bounds read vulnerability. An attacker can leak information on the heap by constructing a zone file payload.

-----
Scanned versions: nixos-21.11: 2128d0aa28e.

Cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160664
