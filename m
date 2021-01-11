From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Mon, 11 Jan 2021 16:48:43 +0000
Message-ID: <107769.c758080133@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-758080133
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man 

I figured that since this ACME issue was annoying but harmless I could deploy to my production servers.  Of course that was a mistake.

On a server with a *single* certificate I'm getting this:

```
Jan 11 16:39:50 moriarty systemd[1]: Starting Renew ACME certificate for redacted.com...
Jan 11 16:39:51 moriarty acme-redacted.com-start[5092]: 2021/01/11 16:39:51 [INFO] [redacted.com] acme: Trying renewal with 727 hours remaining
Jan 11 16:39:51 moriarty acme-redacted.com-start[5092]: 2021/01/11 16:39:51 [INFO] [redacted.com] acme: Obtaining bundled SAN certificate
Jan 11 16:39:51 moriarty acme-redacted.com-start[5092]: 2021/01/11 16:39:51 acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
Jan 11 16:39:51 moriarty systemd[1]: acme-redacted.com.service: Main process exited, code=exited, status=1/FAILURE
```

On servers that have more than one cert they are failing with the "account is not registered" issue.  Trying to run them one at a time does *not* resolve the error.

What info do you need to help me get this sorted out?
