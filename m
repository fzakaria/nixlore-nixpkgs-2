From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Wed, 10 May 2023 03:12:00 +0000
Message-ID: <230851.c1541273922@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1541273922
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I found a bug in the prefixed PATH of the wrapper introduced in f6e7fccfa6b22fb8928fd1c3cf8401f7fef17e11 .

The prefixing `PATH` should be specified as (in Bash)

```bash
"${defaultPathInputs// /\/bin:}${defaultPathInputs:+/bin}"
```

I forgot to add `${defaultPathInputs:+/bin}`, causing the trailing `/bin` to be missing.
