From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.10.3 -> unstable-2021-08-13
Date: Wed, 25 Aug 2021 22:50:54 +0000
Message-ID: <135659.c905927472@nixpkgs.nixlore.dev>
In-Reply-To: <135659@nixpkgs.nixlore.dev>
References: <135659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135659#issuecomment-905927472
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent. Adding

```
  postPatch = ''
    echo 'import multiprocessing; multiprocessing.set_start_method("fork")' >> tests/__init__.py
  '';
```

for darwin allows the tests to pass. Will upstream the tip. (done - https://github.com/huggingface/tokenizers/issues/784)
