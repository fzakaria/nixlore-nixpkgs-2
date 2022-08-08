From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 08 Aug 2022 10:59:44 +0000
Message-ID: <170215.c1207974622@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1207974622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I tried testing this PR with my config for my PPC64 big-endian acquisition cards, and gcc fails to build with this error:
> 
> ```
> configure: error: Configuration option --with-long-double-format is only supported if the default cpu is power7 or newer
> ```

Huh, the actual condition in `configure.ac` doesn't quite match the error message: `--with-long-double-format` is allowed on little-endian regardless of CPU type and is rejected on big-endian unless `--with-cpu` is given explicitly.
