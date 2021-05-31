From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Mon, 31 May 2021 10:50:40 +0000
Message-ID: <112083.c851403992@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-851403992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I've opened https://github.com/NixOS/nixpkgs/pull/124875 which has a bite-sized portion of this PR.

@wwilson You could use this in a flake with

```
inputs.source-combinators.url = "github:hercules-ci/nixpkgs/source-combinators";
outputs = { self, nixpkgs, source-combinators }:
  let
    inherit (source-combinators.lib) sources;
  in
```

which is a good way to validate the new interface and implementation.
