From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 30 Dec 2022 15:08:25 +0000
Message-ID: <207567.c1367963999@nixpkgs.nixlore.dev>
In-Reply-To: <207567@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1367963999
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it on my system successfully

Maybe add a wrapper script around nsenter to manage the database easily. I had to to this manually to reindex faces:
```
sudo nsenter -t 467850 -m -S 64600 -G 64600 --wdns=/var/lib/photoprism /var/lib/photoprism/photoprism-manage faces index
```
467850 is the PID of the service and 64600 the UID of the photoprism user

Also it should follow https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md and use a settings option instead of extraConfig to avoid specific options like originalPath.
