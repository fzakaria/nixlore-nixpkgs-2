From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Sun, 09 Jan 2022 19:46:38 +0000
Message-ID: <110197.c1008361950@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1008361950
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your review

i also wanted to show a notice to change config

```nix
{
networking.firewall.checkReversePath = false; # -> show notice
networking.firewall.checkReversePathNoticePR110197 = false; # -> hide notice
```

sample notice:

> please remove checkReversePath=false from your config. in most cases, this is a workaround for wireguard, which is not needed any longer. if you really want to disable rpfilter, set checkReversePathNoticePR110197=false; to hide this message
