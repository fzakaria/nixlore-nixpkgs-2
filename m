From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Tue, 18 Aug 2020 12:33:01 +0000
Message-ID: <92711.c675450521@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#issuecomment-675450521
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that be the same as having a `declarative` option?

It would be a `declarative` option for every option separately. So you could e.g. do something like

```nix
{
  services.minecraft = {
    whitelist.declarative = true;
    whitelist.value = [ ... ];
    ops.declarative = false;
    # ops is taken from /var/lib/minecraft/ops.json
  };
}
```

And that without having to declare all the `declarative` options manually (so it would be a builtin module system feature)
