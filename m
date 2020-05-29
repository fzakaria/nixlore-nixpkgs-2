From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service does not work or is not well-explained
Date: Fri, 29 May 2020 23:44:14 +0000
Message-ID: <89194.c636238242@nixpkgs.nixlore.dev>
In-Reply-To: <89194@nixpkgs.nixlore.dev>
References: <89194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89194#issuecomment-636238242
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think the Mattermost version in NixOS 20.03 (Mattermost **5.9**) is simply broken.

* Cherry-picking https://github.com/NixOS/nixpkgs/pull/69125, which upgrades to **5.15** still exhibits the same problem
* Cherry-picking https://github.com/NixOS/nixpkgs/pull/82172, which upgrades to **5.20**, makes it **work**
  * Button to create a team appears and you can chat as the admin user

I propose that we merge the **5.20**; the risk of upgrading within a release seems OK given that new installs don't work at all (I guess at best upgrades do work)?
