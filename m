From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Mon, 24 Oct 2022 19:17:04 +0000
Message-ID: <197592.c1289483685@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1289483685
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this can be fixed by adding the following to `cmakeFlags`.

```
    # expected to contain x86_64 if built on such a processor,
    # or be non-empty and not contain it otherwise
    "-DCMAKE_LIBRARY_ARCHITECTURE=${if stdenv.isx86_64 then "x86_64" else "dummy"}"
```
