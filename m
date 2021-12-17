From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2021-44228 (Apache log4j) tracking issue
Date: Fri, 17 Dec 2021 23:24:41 +0000
Message-ID: <150288.c997088035@nixpkgs.nixlore.dev>
In-Reply-To: <150288@nixpkgs.nixlore.dev>
References: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288#issuecomment-997088035
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently don't have time to go through all pull requests and update the table, but it's important to note that the second CVE has had its severity raised and various bypasses for the fixes in 2.15 have surfaced; version 2.15 still appears to be susceptible to RCE depending on the exact configuration/deployment.

Packages should be upgraded to log4j2 2.16 (or 2.12.2) to be considered fixed.

Also note [upstream recommendations](https://logging.apache.org/log4j/2.x/security.html) for mitigation have been updated (deleting the JNDI class instead of disabling lookups through configuration).

Additional reference: [Log4Shell Update: Severity Upgraded 3.7 -> 9.0 for Second log4j Vulnerability (CVE-2021-45046)](https://www.lunasec.io/docs/blog/log4j-zero-day-severity-of-cve-2021-45046-increased/)
