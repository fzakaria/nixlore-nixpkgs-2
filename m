From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Sat, 10 Sep 2022 14:09:25 +0000
Message-ID: <92786.c1242737389@nixpkgs.nixlore.dev>
In-Reply-To: <92786@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#issuecomment-1242737389
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `certbot.withPlugins`, not `certbot.withPackages`, so the following would work:

```
certbot.withPlugins (ps: with ps; [ certbot-dns-cloudflare ])
```

Note `certbot-dns-inwx` isn't packaged yet, but you can take a look at the other existing `certbox-dns-*` plugins, happy to review a PR adding inwx :-)
