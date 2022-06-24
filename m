From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Fri, 24 Jun 2022 22:22:09 +0000
Message-ID: <172849.c1165988255@nixpkgs.nixlore.dev>
In-Reply-To: <172849@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#issuecomment-1165988255
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit late to the party, but I just wanted to point out that the 
```
leaving systemd-boot X in place (Y is not newer)
```
message is a bit poorly worded, IMHO.

Maybe, I am just paranoid, but to me this message reads like `something went wrong when trying to upgrade systemd-boot: the installed version of systemd-boot is newer than the one in nixpkgs`. This message gets printed on every `nixos-rebuild switch`. Perhaps, `systemd-boot-builder` shouldn't print anything when `installed_version == available_version`?
