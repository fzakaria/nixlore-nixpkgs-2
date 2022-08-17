From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] duplicity: 0.8.20 -> 0.8.23
Date: Wed, 17 Aug 2022 16:28:55 +0000
Message-ID: <186934.c1218245592@nixpkgs.nixlore.dev>
In-Reply-To: <186934@nixpkgs.nixlore.dev>
References: <186934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186934#issuecomment-1218245592
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a sidenote for anyone who wishes to use s3 compatible providers other than aws, special config is needed:
```
    targetUrl = "s3://yourbucketname";
    extraFlags = [
...
      "--s3-endpoint-url=https://s3.eu-central-1.yourcustoms3provider.xyz"
    ];
```
This is however missing from duplicity manpage (is only visible in [code](https://gitlab.com/duplicity/duplicity/-/blob/main/duplicity/commandline.py#L577) or [changelog](https://gitlab.com/duplicity/duplicity/-/blob/main/CHANGELOG.md?plain=1#L959))
