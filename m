From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Fri, 24 Mar 2023 21:27:34 +0000
Message-ID: <221851.c1483424222@nixpkgs.nixlore.dev>
In-Reply-To: <221851@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#issuecomment-1483424222
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gun, meet foot.

Original config:

```
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_15;
  };
```

New config:

```
  services.postgresql = {
    enable = true;
    enableJIT = true;
    package = pkgs.postgresql_15;
  };
```

JIT doesn't work. 

Correct config:

```
  services.postgresql = {
    enable = true;
    enableJIT = true;
    package = pkgs.postgresql_15_jit;
  };
```
