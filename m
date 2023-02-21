From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: More meta pkg config modules
Date: Tue, 21 Feb 2023 02:07:49 +0000
Message-ID: <216096.c1437763295@nixpkgs.nixlore.dev>
In-Reply-To: <216096@nixpkgs.nixlore.dev>
References: <216096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216096#issuecomment-1437763295
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for `jack` (I wouldn't be surprised if other packages were affected as well), this breaks the source derivation:

```
nix-repl> jack2.src.urls
[ "https://github.com/jackaudio/jack2/archive/v23.05pre-git.tar.gz" ]
```

Safe to say, the NixOS version should not be ending up in random package source URLs. I haven't the slightest clue what is causing this, either, and I'm a little afraid to look.

(To clarify: I tried reverting c733f0bf8ad39186b9d14d4fb4d0bc1394b93940 and the issue disappears.)
