From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: load configuration from outside the nix store
Date: Tue, 12 Jan 2021 18:57:06 +0000
Message-ID: <109109.c758867061@nixpkgs.nixlore.dev>
In-Reply-To: <109109@nixpkgs.nixlore.dev>
References: <109109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109109#issuecomment-758867061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did someone check ofono works without `/etc/ofono/phonesim.conf` existing? Sometimes projects crash if they cannot find their configuration file but they work fine when empty file is there.

Also this issue is typically fixed by the following for autotools projects:

```nix
configureFlags = [ "--sysconfdir=/etc" ];
installFlags = [ "SYSCONFDIR=${placeholder "out"}/etc" ];
```
