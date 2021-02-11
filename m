From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_tileserv: 1.0.6 -> 1.0.7
Date: Thu, 11 Feb 2021 21:23:29 +0000
Message-ID: <112816.c777800983@nixpkgs.nixlore.dev>
In-Reply-To: <112816@nixpkgs.nixlore.dev>
References: <112816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112816#issuecomment-777800983
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112816` at 709ee60e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pg_tileserv <https://gist.github.com/aa33dfbca283de6328975ff8e254f056>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/pg_tileserv/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=-s -w -X main.programVersion=${version}" ];
   |   ^
```
