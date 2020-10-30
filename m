From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncHTTP: init at 0.47
Date: Fri, 30 Oct 2020 12:38:40 +0000
Message-ID: <102066.c719528197@nixpkgs.nixlore.dev>
In-Reply-To: <102066@nixpkgs.nixlore.dev>
References: <102066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102066#issuecomment-719528197
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe with some patching (e.g. `plan skip_all unless ...` on the test scripts needing network,) not sure how to do that here (yet) though :D

You can remove files for tests that are failing in t/ for instance:

```
  preCheck = stdenv.lib.optionalString stdenv.isDarwin ''
    rm t/foo.t t/bar.t
  '';
```

or, for quick patches, `substituteInPlace` is quite useful. There are a couple of examples in `perl-packages.nix`.
