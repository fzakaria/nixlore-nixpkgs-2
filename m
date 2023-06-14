From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 23:25:51 +0000
Message-ID: <236295.c1592119989@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592119989
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to use this PR and set `services.lemmy.database.uri` to use the unix domain socket. You're hitting [LemmyNet/lemmy#2945](https://github.com/LemmyNet/lemmy/issues/2945). Make sure you've added the NixOS module for Lemmy from your base system to `disabledModules`.
> 
> For example: [or.computer.surgery/charles/servy-fleet/-/commit/b9279669a047ec75ad49c8abef0b6e4418de4c44](https://or.computer.surgery/charles/servy-fleet/-/commit/b9279669a047ec75ad49c8abef0b6e4418de4c44)

Thanks, I've actually figured it out.
`database.uri = "postgres:///lemmy?host=/run/postgresql&user=lemmy";`
I couldn't figure out how to do authentication with the database though, so I added this part:
```nix
    systemd.services.lemmy.serviceConfig = {
      User = "lemmy";
      DynamicUser = lib.mkForce false;
    };
```
and I'm not sure if this is correct, but I hope I'm not adding some security vulnerabilities with it

my instance is up at https://lemmy.neoney.dev
