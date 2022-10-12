From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: 2.2.0 -> 2.3.1
Date: Wed, 12 Oct 2022 08:36:07 +0000
Message-ID: <195639.c1275796271@nixpkgs.nixlore.dev>
In-Reply-To: <195639@nixpkgs.nixlore.dev>
References: <195639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195639#issuecomment-1275796271
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert nixpkgs maintainer names don't always correspond directly with github usernames.

If someone is a maintainer you can just leave it to ofborg to add them as a PR reviewer

Or do this:

```
λ get-maintainer-gh() { nix-instantiate -A lib.maintainers."$1".github --eval --strict; }
λ get-maintainer-gh jk
"06kellyjac"
```

add ` | cut -d\" -f2` or ` | sed 's/"//g'` to trim the quotes if you want
