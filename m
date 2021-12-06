From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: fix permission for ddclient.conf
Date: Mon, 06 Dec 2021 20:52:14 +0000
Message-ID: <148179.c987197656@nixpkgs.nixlore.dev>
In-Reply-To: <148179@nixpkgs.nixlore.dev>
References: <148179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148179#issuecomment-987197656
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this not completely break the service? It doesn't change the owner to the same as the ddclient server (which is somewhat difficult due to it being a `DynamicUser`), so this now makes the service completely unusable because the config is only readable by its owner, `root`:

```
ddclient[871397]: WARNING:  file /run/ddclient/ddclient.conf: Cannot open file '/run/ddclient/ddclient.conf'. (Permission denied)
```

Given that the RuntimeDirectory was only readable by the ddclient service, the warning this PR fixes was spurious and not indicative of an actual information leak. I'm not sure of what a quick fix would be due to DynamicUser, but would at least request a revert of this so the service can work again?
