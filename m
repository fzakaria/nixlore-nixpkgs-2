From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwatch: 0.3.6 -> 0.3.7
Date: Fri, 08 Jul 2022 13:41:12 +0000
Message-ID: <180268.c1179003291@nixpkgs.nixlore.dev>
In-Reply-To: <180268@nixpkgs.nixlore.dev>
References: <180268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180268#issuecomment-1179003291
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add a version test:

```
{ /.../, testers, hwatch }:

/.../
  passthru.tests.version = testers.testVersion {
    package = hwatch;
    command = "hwatch --version";
    version = version;
  };
```

* Remember to add testers and hwatch as function arguments.
