From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-json fails to build
Date: Thu, 07 Jan 2021 20:30:41 +0000
Message-ID: <108597.c756365775@nixpkgs.nixlore.dev>
In-Reply-To: <108597@nixpkgs.nixlore.dev>
References: <108597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108597#issuecomment-756365775
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cideM thanks, that seems like a good direction. I tried your patch on NixOS and get the same error that you did above, but it looks to me like the cause is this:
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package tasty-hunit (tasty-hunit-0.10.0.3-4wguvogZyNxJRAz5uO7ZGq) requires tasty-1.2.3-XeiaYFZWJEFahNZ6NTbQD
      package tasty-silver (tasty-silver-3.2.1) requires tasty-1.4.0.2-FNAwtiP3bq72h444LA9ZHW
      package tasty-silver (tasty-silver-3.2.1) requires tasty-1.4.0.2-FNAwtiP3bq72h444LA9ZHW
```

Overriding `tasty-hunit` as you did for `tasty-silver` then results in a cascade of similar warnings for other dependencies, so I'm not sure of the best way to approach this.
