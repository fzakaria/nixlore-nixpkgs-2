From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 13:20:27 +0000
Message-ID: <119816.r641064157@nixpkgs.nixlore.dev>
In-Reply-To: <119816@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#pullrequestreview-641064157
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks over-engineered. Why not instead do
```nix
lib.makeBinPath ([ /* ... */ ] ++ lib.optional (!archivemount.meta.unsupported) archivemount);
```
