From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Sun, 13 Nov 2022 00:32:14 +0000
Message-ID: <200917.r1178175269@nixpkgs.nixlore.dev>
In-Reply-To: <200917@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#pullrequestreview-1178175269
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Used the following to confirm that it works as intended:

```
let
  pkgs = import ./. { };
in pkgs.runCommand "foo" {
  succeedOnFailure = true;
  } ''
    mkdir $out
    echo foo > $out/foo
    exit 1
  ''
```

Thank you! :-)

Reviewed-by: knedlsepp <knedlsepp@users.noreply.github.com>
