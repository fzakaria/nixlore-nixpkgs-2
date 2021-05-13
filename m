From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/merge-staging.yml: Include branch in comment
Date: Thu, 13 May 2021 12:01:32 +0000
Message-ID: <122814.c840510555@nixpkgs.nixlore.dev>
In-Reply-To: <122814@nixpkgs.nixlore.dev>
References: <122814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122814#issuecomment-840510555
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched from JSON object access

```js
fromJSON('{"true-false": " from master to staging-next", "false-true": " from staging-next to staging"}, "false-false": ""}')[format('{0}-{1}', steps.staging_next.outcome == 'failure', steps.staging.outcome == 'failure')]
```

to short-circuiting boolean operators, which makes it almost slick:

```js
(steps.staging_next.outcome == 'failure' && ' from master to staging-next') || ((steps.staging.outcome == 'failure' && ' from staging-next to staging') || '')
```
