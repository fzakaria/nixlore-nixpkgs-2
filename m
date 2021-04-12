From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 14:14:32 +0000
Message-ID: <119110.c817849325@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-817849325
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What about running ExecStartPre as root (with the `+`) and using
> 
> Better not to give root rights.
> `systemd.tmpfiles.rules` automatically monitors directory permissions, and automatically fixes.

Ok fine, keep using tmpfiles.

> > What about [6f4bc2d](https://github.com/NixOS/nixpkgs/commit/6f4bc2d4724ecbe42b28eda4bb7f63ea3bbc43b5) combined with the other parts?
> 
> And needed return:
> 
> ```
>           redis:
>             auth: '$(cat ${cfg.redis.passwordFile})'
> ```
I can clean this up but I think I have the part you mean in ~~https://github.com/NixOS/nixpkgs/commit/66af696ba1de31062c1c62c8e784702fa436ea95#diff-4777ecc9c39f65314c4616d1287b6082fac99fefff66fe2251688dbf467ffca3L289~~
(see next comment)
