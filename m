From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 5.1.59 -> 8.0.31
Date: Sat, 03 Dec 2022 14:44:47 +0000
Message-ID: <203662.c1336174238@nixpkgs.nixlore.dev>
In-Reply-To: <203662@nixpkgs.nixlore.dev>
References: <203662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203662#issuecomment-1336174238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vulnerability in the MySQL Connectors component of Oracle MySQL (subcomponent: Connector/J). Supported versions that are affected are 8.0.15 and prior. Difficult to exploit vulnerability allows high privileged attacker with logon to the infrastructure where MySQL Connectors executes to compromise MySQL Connectors. Successful attacks require human interaction from a person other than the attacker. Successful attacks of this vulnerability can result in takeover of MySQL Connectors.

I think we could certainly leave 22.05 as is and only debate 22.11. Why?

- Difficult to exploit
- Only for highly privileged attackers
- Attacker needs to fool someone into complying

Prior art: https://security-tracker.debian.org/tracker/CVE-2019-2692

If we intend to go for the backport we need to test as many apps as possible, because regressions in apps like keycloak, jira, confluence will be highly problematic.
