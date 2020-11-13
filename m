From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Fri, 13 Nov 2020 00:52:23 +0000
Message-ID: <103393.c726434830@nixpkgs.nixlore.dev>
In-Reply-To: <103393@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#issuecomment-726434830
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice amazing, updating the channel fixed the initial problem, thanks!

now I get this new error.

```
Nov 13 00:35:44.887 ERROR vector: Configuration error: "/nix/store/qiw20ic94pzsklar8cbh336dpxj0va8j-vector.toml": unknown variant `journald`, expected one of `docker`, `file`, `generator`, `http`, `internal_metrics`, `kafka`, `logplex`, `prometheus`, `socket`, `splunk_hec`, `statsd`, `stdin`, `syslog`, `vector` for key `sources.input.type`
```

After checking at journald, vector should be added in a supplementary group if it wants to access journald data. I thought that might be the problem. I added a feature flag for journaldAccess. However even after trying that, I still run into the same error
https://vector.dev/docs/reference/sources/journald/#user-permissions

I checked into the default sources included, and it looks like journald is there
https://github.com/timberio/vector/blob/0f63b7efa02325d97a18ba5ed548c6ded8004131/Cargo.toml#L297
doing a git blame shows it was added 9 months ago
https://github.com/timberio/vector/blame/0f63b7efa02325d97a18ba5ed548c6ded8004131/Cargo.toml#L297

I'm not sure why this is happening. I'm open to test things if anybody has ideas.
