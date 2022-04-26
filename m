From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Tue, 26 Apr 2022 23:00:43 +0000
Message-ID: <169966.c1110327609@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1110327609
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to consider: If you search on [nixpkgs unstable](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=gksu), `gksu` has been removed through this [PR](https://github.com/NixOS/nixpkgs/pull/155061). Although your changes would work on 21.11, it looks like building it on unstable is not working as expected:

```
·> doas nixos-rebuild test --flake ".#" -p test
building the system configuration...
error: gksu has been removed
```

I'm throwing this one because we are close to throw a new version, so if this got merged before the version update, you would need to deal with this later.
