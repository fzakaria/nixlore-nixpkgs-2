From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Fri, 30 Aug 2024 22:59:36 +0000
Message-ID: <236293.c2322535799@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-2322535799
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way to go here is:
1. boot your old working generation
2. export/backup the Unifi state via the webui
3. stop Unifi
4. back up the state directory manually just in case
5. nuke the state directory, then reboot into current NixOS with your desired Unifi and mongodb builds
6. import the Unifi backup

That's what I did for my 24.05 update. Saves the laborious and error-prone series of manual database upgrades.
