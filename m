From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Wed, 08 Mar 2023 08:09:34 +0000
Message-ID: <218300.c1459698342@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#issuecomment-1459698342
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eken-beep  in your recent commits you are trying to delete pkgs/applications/networking/cluster/argocd-autopilot/default.nix

if this gets merged then that file will be removed from reposiroy, but its still rerefenced in all-packages.nix thats why ofborg-eval failed

there are many ways of fixing this, here is one of them

```
git rebase -i ef2a78723ea69ebf2b59a7f4602f5e0cf7d00db3
```
this will open text editor $EDITOR

in there,we want to remove commits that introduce changes to argocd-autopilot, and we want to sqash you last commit that removes cmake

result looks like 
```
pick 55ee253d09b maintainers: eken
pick 3dad25c5bbf wmenu: init at 0.1.2
squash 9194a98af73 Update default.nix
```

after that you should be left with just 2 commits and changes that only related to wmenu and you being maintainer
