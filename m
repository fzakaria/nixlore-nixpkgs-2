From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scorecard: add developer-guy to maintainers list
Date: Mon, 13 Mar 2023 17:34:48 +0000
Message-ID: <220881.c1466599886@nixpkgs.nixlore.dev>
In-Reply-To: <220881@nixpkgs.nixlore.dev>
References: <220881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220881#issuecomment-1466599886
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone is a maintainer you can just leave it to ofborg to add them as a PR reviewer

Or do this:

```
λ get-maintainer-gh() { nix-instantiate -A lib.maintainers."$1".github --eval --strict; }
λ get-maintainer-gh jk
"06kellyjac"
```

add ` | cut -d\" -f2` or ` | sed 's/"//g'` to trim the quotes if you want
