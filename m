From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename 1000101 to b1000101
Date: Wed, 10 Jun 2020 18:30:45 +0000
Message-ID: <90029.c642184438@nixpkgs.nixlore.dev>
In-Reply-To: <90029@nixpkgs.nixlore.dev>
References: <90029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90029#issuecomment-642184438
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternately, we could explicitly use `maintainers."1000101"`.
> 
> It also feels like a good reason to support attrsets in `meta.maintainers` so that we can do `meta.maintainers = { inherit (lib.maintainers) "1000101"; };`.

The problem is that it is easy to get wrong. I had another [PR](https://github.com/NixOS/nixpkgs/pull/89809#discussion_r436741214) where somebody introduced a bug:

```diff
- maintainers = with maintainers; [ maintainers."1000101" ];
+ maintainers = with maintainers; [ "1000101" mdlayher ];
```

Which was the motivation to create this PR. Do really want to leave this trip wire for something else to fall over?
