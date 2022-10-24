From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Mon, 24 Oct 2022 03:32:43 +0000
Message-ID: <196304.c1288367374@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1288367374
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and navidrome caches transcodings in the data dir.  These size-0 files are probably related:

```
$ sudo fd -lp --type f 'trans' /var/lib/private/navidrome
-rw------- 1 navidrome navidrome    0 Oct 23 22:27 /var/lib/private/navidrome/cache/transcoding/04/16/0416475a15647fe3e09a8ca41eec044b0745f0b1
-rw------- 1 navidrome navidrome 2.2M Oct 23 23:28 /var/lib/private/navidrome/cache/transcoding/05/cc/05ccd5ab7459ca74e39d3eefe8d896777afbcf5b
-rw------- 1 navidrome navidrome    0 Oct 23 22:27 /var/lib/private/navidrome/cache/transcoding/06/37/0637505ab7b929951a6ee93b3fd463dc6daaa13c
-rw------- 1 navidrome navidrome 3.8M Oct 22 11:12 /var/lib/private/navidrome/cache/transcoding/07/30/07301e0c8d9455760ad2dbf46e93be78238e5122
-rw------- 1 navidrome navidrome 5.2M Oct 22 11:11 /var/lib/private/navidrome/cache/transcoding/0b/77/0b77b0ff470d880b9e0f4c9e0a96d64af3226272
-rw------- 1 navidrome navidrome 2.4M Oct 23 23:28 /var/lib/private/navidrome/cache/transcoding/0b/bb/0bbbf10b19df4245dfa0bba5931f028a6e502326
-rw------- 1 navidrome navidrome 2.2M Oct 23 23:27 /var/lib/private/navidrome/cache/transcoding/12/af/12af5bcc98dc5177179a67d24b9ba6ecf4f225c0
-rw------- 1 navidrome navidrome 5.6M Oct 22 11:12 /var/lib/private/navidrome/cache/transcoding/18/f1/18f19455fc36953ad3c51d1507edbdc16b61cd05
-rw------- 1 navidrome navidrome    0 Oct 23 22:40 /var/lib/private/navidrome/cache/transcoding/19/a0/19a026f748c9f7c8b7989b62d6afe2a57e33f9bd
# . . .
```
