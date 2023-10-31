From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious messages when setting environment.usrbinenv to null
Date: Tue, 31 Oct 2023 06:00:59 +0000
Message-ID: <260658.c1786502486@nixpkgs.nixlore.dev>
In-Reply-To: <260658@nixpkgs.nixlore.dev>
References: <260658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260658#issuecomment-1786502486
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I opened #264523. On second thought `-d` is preferable to `-e` because if for whatever reason `/usr/bin` or `/usr` are files we probably shouldn't touch them. Rather, it should basically be a perfect inverse of

```bash
        mkdir -p /usr/bin
        chmod 0755 /usr/bin
        ln -sfn ${config.environment.usrbinenv} /usr/bin/.env.tmp
        mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
```
