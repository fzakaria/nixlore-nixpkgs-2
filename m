From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: update sha256, fix build
Date: Fri, 09 Apr 2021 09:27:28 +0000
Message-ID: <118858.c816552088@nixpkgs.nixlore.dev>
In-Reply-To: <118858@nixpkgs.nixlore.dev>
References: <118858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118858#issuecomment-816552088
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that @aanderse and @SuperSandro2000. 

I tried to find out the changed `sha256` when doing the update to `1.2.0` in the previous PR by using a dummy value, and usually nix fails and tells me the computed one. In this case, it gave me exactly the same as the old one. I should have digged a little deeper...

How do you compute it yourselves?

Anyway, I googled a bit and tried `nix-prefetch-git` :

```
$ nix-prefetch-git --url https://github.com/diasurgical/devilutionX --rev 1700c775
...
git revision is 1700c775478e10c8ed85a648a177842b5e373fe1
path is /nix/store/5l9m68vyv42pd4pganmaf0d17g3csjsj-devilutionX-1700c77
git human-readable version is 1.2.0
Commit date is 2021-04-06 07:51:05 +0200
hash is 034xkz0a7j2nba17mh44r0kamcblvykdwfsjvjwaz2mrcsmzkr9z
{
  "url": "https://github.com/diasurgical/devilutionX",
  "rev": "1700c775478e10c8ed85a648a177842b5e373fe1",
  "date": "2021-04-06T07:51:05+02:00",
  "path": "/nix/store/5l9m68vyv42pd4pganmaf0d17g3csjsj-devilutionX-1700c77",
  "sha256": "034xkz0a7j2nba17mh44r0kamcblvykdwfsjvjwaz2mrcsmzkr9z",
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

Which gives the same sha256 as yours. I'll use `nix-prefetch-git` from now on! (Unless there is a simpler way of doing it...)
