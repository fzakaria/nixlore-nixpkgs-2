From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: apply toPythonApplication
Date: Sun, 27 Mar 2022 15:41:35 +0000
Message-ID: <165906.c1079956767@nixpkgs.nixlore.dev>
In-Reply-To: <165906@nixpkgs.nixlore.dev>
References: <165906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165906#issuecomment-1079956767
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Poetry should be installed as an application, not just a library.

why is this necessary?
diffoscope doesn't show a difference between before and after this pr

```
A distinction is made between applications and libraries, however, sometimes a
package is used as both. In this case the package is added as a library to
`python-packages.nix` and as an application to `all-packages.nix`. To reduce
duplication the `toPythonApplication` can be used to convert a library to an
application.
```

this is poetry is built with `poetry2nix.mkPoetryApplication` and therefore it is not necessary to use `toPythonApplication`
