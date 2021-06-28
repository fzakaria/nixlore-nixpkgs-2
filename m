From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Mon, 28 Jun 2021 21:21:51 +0000
Message-ID: <128516.c870053199@nixpkgs.nixlore.dev>
In-Reply-To: <128516@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#issuecomment-870053199
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested this and it seems to work, but where does vault shell out to awk? I can't find the invocation in the upstream repo.

I found some in a dependency though:
```
vendor/github.com/prometheus/procfs/ttar
349:            lines=$(wc -l "$file"|awk '{print $1}')
351:            if [[ "$(wc -c "$file"|awk '{print $1}')" -gt 0 ]] && \
```
