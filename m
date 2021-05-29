From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Sat, 29 May 2021 13:37:23 +0000
Message-ID: <124502.c850834981@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-850834981
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, digging into the `config.log` it now wants the `SystemConfiguration` framework for darwin:

```
configure:20943: checking for gethostbyname
configure:20943: clang -o conftest -Qunused-arguments -Os -Werror=partial-availability   -framework SystemConfiguration conftest.c  >&5
ld: framework not found SystemConfiguration
```

the problem with this being that adding it causes a reference loop.
