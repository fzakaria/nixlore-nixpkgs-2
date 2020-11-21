From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Refresh instance metadata on boot
Date: Sat, 21 Nov 2020 05:35:56 +0000
Message-ID: <104456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104456
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Re-fetch instance meta data/user data on each boot. This means that we can stop instances, change user data, reboot the instance, and expect the new user data to actually be applied.

~~**NOTE** I tried to cargo-cult the docbook but I must have screwed it up. Help please?~~ Never mind, my test instance ran out of memory trying to rebuild docs.

###### Things done

* Built an EC2 AMI at commit f2ca527 (i.e., everything but the docbook changes), launched that AMI with no user data, stopped the instance, set up some user data and rebooted the instance, and checked that the user data was being applied.

Ping @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104456
base-commit: 3c803117b8e0d3bbc8b14ae7b8641514f34463f3
