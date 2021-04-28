From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Wed, 28 Apr 2021 07:01:30 +0000
Message-ID: <118917.c828200544@nixpkgs.nixlore.dev>
In-Reply-To: <118917@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#issuecomment-828200544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the current state doesn't actually fix the problem. The only way to do that is using the i586-unknown-linux-gnu target, but that doesn't have a bootstrap tarball, which makes everything super complicated.

I solved it for now by cross-compiling for i686, but using rustc target i586:

```
crossSystem = {
  config = "i686-unknown-linux-gnu";
  rustc.config = "i586-unknown-linux-gnu";
};
```

But this only works for cross-compiling because of the missing bootstrap tarball.
