From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Tue, 18 Jul 2023 16:36:19 +0000
Message-ID: <232414.r1535468883@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#pullrequestreview-1535468883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we might now have naming conflicts if the internal package name is uppercase like for Twisted, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md?plain=1#L1940-L1945

```
 ➜ nix build .#python3.pkgs.twisted.dist

 ➜ ls -lah result-dist
lrwxrwxrwx sandro users 75 B Tue Jul 18 18:42:11 2023  result-dist ⇒ /nix/store/bjc37hqna1g8374d6hp9aq4069dinva9-python3.10-twisted-22.10.0-dist
```

Also we should really add some helpful error messages otherwise people might be really confused if such a case happens for another package.
