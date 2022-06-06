From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yersinia: add -fcommon workaround
Date: Mon, 06 Jun 2022 08:11:28 +0000
Message-ID: <176461.c1147172418@nixpkgs.nixlore.dev>
In-Reply-To: <176461@nixpkgs.nixlore.dev>
References: <176461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176461#issuecomment-1147172418
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's the other way around: `./configure` is geenrated in `.nix` file, but some of `.dev` depends are missing (like `glib.dev`):

```
configure.in:828: error: possibly undefined macro: AM_GLIB_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
Running ./configure ...
checking build system type... ./config.guess: unable to guess system type
```

Added `glib` as a build depend. I wonder if `gtk` and others are needed unconditionally as well.
