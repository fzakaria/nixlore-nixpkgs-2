From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: support nix2container format
Date: Wed, 10 Jul 2024 10:37:40 +0000
Message-ID: <175486.c2220155614@nixpkgs.nixlore.dev>
In-Reply-To: <175486@nixpkgs.nixlore.dev>
References: <175486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175486#issuecomment-2220155614
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the same format, but it was possible to use the `streamLayeredImage` output with `skopeo` like this:
```
./result | gzip -1 | skopeo --insecure-policy copy docker-archive:/dev/stdin containers-storage:xyz:123
```

Since that is supported the destination could be anything that skopeo supports. I am not sure about the performance of this yet though.

So would the plan be to create a patched `skopeo` in nixpkgs and then also support outputting in this format?
