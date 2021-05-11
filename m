From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 11 May 2021 13:26:47 +0000
Message-ID: <121714.c838473884@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-838473884
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! On Darwin:

```bash
$ cat $HOME/Downloads/test.conf
nat64_prefix = 2a00:1098:2b::
$ printf 'GET /plain HTTP/1.1\nHost: ipecho.net\n\n' | env TNAT64_CONF_FILE=$HOME/Downloads/test.conf result/bin/tnat64 result-2/bin/nc 34.117.59.81 80
HTTP/1.1 200 OK
access-control-allow-origin: *
content-type: text/html; charset=utf-8
content-length: 14
date: Tue, 11 May 2021 13:17:23 GMT
x-envoy-upstream-service-time: 1
Via: 1.1 google

(my IP)
```
