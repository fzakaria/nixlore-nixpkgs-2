From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Mon, 24 Apr 2023 11:08:55 +0000
Message-ID: <224258.c1519932231@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1519932231
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation, dropping only `--glob-config` works. Dropping the whole `--glob-config '${cfgN.datadir}/config/config.php'`  result a failure with:

```console
× No redis server is configured
```

It needs an option to set `REDIS_URL`.
