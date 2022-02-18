From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: h2-1.4.199: 2 advisories [9.8]
Date: Fri, 18 Feb 2022 15:28:28 +0000
Message-ID: <160658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160658
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=h2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=h2+in%3Apath&type=Code)

* [ ] [CVE-2021-42392](https://nvd.nist.gov/vuln/detail/CVE-2021-42392) CVSSv3=9.8 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2022-23221](https://nvd.nist.gov/vuln/detail/CVE-2022-23221) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-42392

The org.h2.util.JdbcUtils.getConnection method of the H2 database takes as parameters the class name of the driver and URL of the database. An attacker may pass a JNDI driver name and a URL leading to a LDAP or RMI servers, causing remote code execution. This can be exploited through various attack vectors, most notably through the H2 Console which leads to unauthenticated remote code execution.

### CVE-2022-23221

H2 Console before 2.1.210 allows remote attackers to execute arbitrary code via a jdbc:h2:mem JDBC URL containing the IGNORE_UNKNOWN_SETTINGS=TRUE;FORBID_CREATION=FALSE;INIT=RUNSCRIPT substring, a different vulnerability than CVE-2021-42392.

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @2chilled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160658
