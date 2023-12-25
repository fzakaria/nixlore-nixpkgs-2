From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Argument #2 ($key) cannot be empty in file...
Date: Mon, 25 Dec 2023 10:45:59 +0000
Message-ID: <253536.c1868922836@nixpkgs.nixlore.dev>
In-Reply-To: <253536@nixpkgs.nixlore.dev>
References: <253536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253536#issuecomment-1868922836
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you're nto affected by the following case? https://github.com/nextcloud/server/issues/34012#issuecomment-1807093454

Regarding the patch: since it seems completely untested (from what the author says) and isn't even a proper patch, but the method with the patch applied, I don't think that we should apply this to nixpkgs.

You however can like this:

```nix
nextcloud.overrideAttrs ({ patches ? [], ... }: {
  patches = patches ++ [ ./your-fix.patch ];
})
```
