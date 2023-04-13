From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.control: update 3.5.1 -> 3.5.2
Date: Thu, 13 Apr 2023 17:26:27 +0000
Message-ID: <226045.c1507345768@nixpkgs.nixlore.dev>
In-Reply-To: <226045@nixpkgs.nixlore.dev>
References: <226045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226045#issuecomment-1507345768
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `autoreconfHook` and using it inside the `src` directory fixes the compilation issue
```
In file included from __control_helper_functions__.cc:1:
is_real_scalar.cc:29:10: fatal error: config.h: No such file or directory
   29 | #include "config.h"
      |          ^~~~~~~~~~
```

I do not know why this is required, as the top-level `Makefile` _should_ enter the `src` directory and do the same thing, but it does not seem to "take". So I manually force it instead.
