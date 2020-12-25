From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Fri, 25 Dec 2020 18:54:48 +0000
Message-ID: <102225.c751281633@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-751281633
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair, I'm just catching up with the rest of the thread now. What if we just sidestep the owner/group thing altogether, and just say `owner = "~sircmpwn";`? And if group support is added further down the line with some other sigil, we can just do `owner = "^group"`, without having to change the fetcher code? You could still have a shorthand as follows:

```nix
{ user ? null
, owner ? "~${user}"
}
```

And if/when they make up their mind about what sigil to use, you could update that to:


```nix
{ user ? null
, group ? null
, owner ? if !isNull group then "^${group}" else "~${user}"
}
```

But in any case there's no reason for this PR to be blocked on that.
