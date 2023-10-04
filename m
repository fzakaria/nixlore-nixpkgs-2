From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Wed, 04 Oct 2023 18:04:52 +0000
Message-ID: <258968.c1747394199@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1747394199
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the closure size difference is bigger:

```
$ du -sch $(nix-store -qR /nix/store/4d0zv8qliz8bwysrhm4f7wwzg4vagxry-uhd-4.4.0.0) | grep total
652M    total
$ du -sch $(nix-store -qR /nix/store/mbyymjcgxdbc85r79n39l92vphfs7pgp-uhd-4.4.0.0) | grep total
771M    total
```

(18% increase.)

But personally I'd rather have one uhd package with enableUtils = true than to split them. Given that uhd itself is ~500 MB, adding an extra package isn't exactly free.
