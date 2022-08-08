From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix tests on darwin
Date: Mon, 08 Aug 2022 21:49:30 +0000
Message-ID: <185634.c1208648296@nixpkgs.nixlore.dev>
In-Reply-To: <185634@nixpkgs.nixlore.dev>
References: <185634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185634#issuecomment-1208648296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is _one_ way of doing it. When I need to skip `unittest` tests, I tend to just do

```
  preCheck = ''
    substituteInPlace tests/test_foo.py \
      --replace 'test_bar_baz' 'dont_test_bar_baz' \
      --replace 'test_qux' 'dont_test_qux'
  '';
```

to prevent `unittest` considering these as tests. It's generally less fragile than a patch.
