From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Thu, 22 Dec 2022 04:43:25 +0000
Message-ID: <205561.c1362405554@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1362405554
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks in presence of backend DNS names in nginx configuration, since the sandbox can't access DNS:

```
2022/12/22 04:39:50 [emerg] 7#7: host not found in upstream "xxx.yyy.zzz" in /build/conf:793
```

```
proxy_pass https://xxx.yyy.zzz:443;
```
