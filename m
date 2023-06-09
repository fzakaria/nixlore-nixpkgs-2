From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Fri, 09 Jun 2023 19:12:08 +0000
Message-ID: <236560.c1585024876@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-1585024876
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, `msginit` output changed again:

```
    #   --- cfg/multiple-nopotpo/_multiple.de.po        2023-01-01 00:30:43.000000000 +0000
    #   +++ tmp/cfg/multiple-nopotpo-cur/multiple.de.po 2023-06-09 19:08:11.253778396 +0000
    #   @@ -1,7 +1,8 @@
    #    # German translations for po package
    #   -# Copyright (C) 2020 Free Software Foundation, Inc.
    #   +# German translation for po
    #   +# Copyright (C) 2023 Free Software Foundation, Inc.
    #    # This file is distributed under the same license as the po package.
    #   -# Automatically generated, 2020.
    #   +# Automatically generated, 2023.
```

The date is different (as in mquinson/po4a#338), but what I didn't notice at first glance is that `po package` has also changed to `po`. Presumably that's new in `gettext` 0.21.1. It'll need an upstream issue against po4a
