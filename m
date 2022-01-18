From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Tue, 18 Jan 2022 07:44:07 +0000
Message-ID: <154120.c1015146457@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1015146457
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~That doesn't seem relevant and Nix is not using `--with-undefined-behavior-sanitizer` or `--with-pydebug`.~~

That seems to be it. Comparing it with the [last successful build](https://hydra.nixos.org/build/161750402/nixlog/2), the only difference appears to be that, when building the sysconfig `python.exe`, Python is passing:

```
-Wl,-stack_size,1000000
```

https://github.com/python/cpython/pull/28280
