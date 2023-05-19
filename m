From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot extend preStart for dendrite service
Date: Fri, 19 May 2023 11:07:30 +0000
Message-ID: <232799.c1554411700@nixpkgs.nixlore.dev>
In-Reply-To: <232799@nixpkgs.nixlore.dev>
References: <232799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232799#issuecomment-1554411700
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work:

```
systemd.services.dendrite.serviceConfig.ExecStartPre = [ "additional start script" ];
```

BTW, I do not use this module any more.

Related https://github.com/NixOS/nixpkgs/pull/178447
