From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: create nuget source seperately from package
Date: Fri, 29 Oct 2021 15:27:30 +0000
Message-ID: <142920.r793173371@nixpkgs.nixlore.dev>
In-Reply-To: <142920@nixpkgs.nixlore.dev>
References: <142920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142920#pullrequestreview-793173371
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

looks like the difference in rebuilds is deps name:

```
$ nix-diff /nix/store/wkary2c9inbqslm0pxfj88dkrw3vcls3-btcpayserver-1.2.4.drv /nix/store/0zj3w2z9cg9bgc5ya8137szfbxy7jnz0-btcpayserver-1.2.4.drv
- /nix/store/wkary2c9inbqslm0pxfj88dkrw3vcls3-btcpayserver-1.2.4.drv:{out}
+ /nix/store/0zj3w2z9cg9bgc5ya8137szfbxy7jnz0-btcpayserver-1.2.4.drv:{out}
• The set of input derivation names do not match:
    - Nuget-5.6.0.6489
    - btcpayserver-1.2.4-nuget-deps
    + btcpayserver-nuget-source
 ```
 
 ```
 https://github.com/NixOS/nixpkgs/pull/142920

6 packages built:
alttpr-opentracker btcpayserver depotdownloader discordchatexporter-cli nbxplorer ryujinx
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
