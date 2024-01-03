From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Wed, 03 Jan 2024 18:25:49 +0000
Message-ID: <142412.c1875787660@nixpkgs.nixlore.dev>
In-Reply-To: <142412@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#issuecomment-1875787660
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand why we special case `--rbind` for containers only?  Why don't  we do

```
mount --rbind /nix/store /nix/store
```

in both container and non-container cases?

It's confusing to me to have these special cases!

Also I think what is meant is _recursive_  bind mounts? not _atomic_ ? What  part of this change make things atomic?
