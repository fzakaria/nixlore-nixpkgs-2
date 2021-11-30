From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlp4: add new versions
Date: Tue, 30 Nov 2021 11:11:15 +0000
Message-ID: <147452.c982534097@nixpkgs.nixlore.dev>
In-Reply-To: <147452@nixpkgs.nixlore.dev>
References: <147452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147452#issuecomment-982534097
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure I understand the motivation…

*context for the output below: nixpkgs-provided ocaml and opam in the system environment, opam set to use the system compiler*
```
$ opam install camlp4
[...]
#=== ERROR while compiling camlp4.4.12+system =================================#
[...]
# output-file ~/.opam/log/camlp4-35546-fdcc53.out
[...]
$ sed 3q ~/.opam/log/camlp4-35546-fdcc53.out
Please install a system-wide version of camlp4.  This is necessary since you
are using OCaml 4.02.0 and the system compiler switch (which uses your
preexisting installation rather than compile one from scratch).
```

> Please also fix the assertion in the `lablgtk-extras` package to disable it for OCaml ≥ 4.13 (before adding `camlp4` for OCaml 4.13), thanks.

OK, I've walked this PR back to 4.12 for the time being; once it gets merged, I'll put in another PR to fix the assertion in `lablgtk-extras`, then another to expose `camlp4` for 4.13. Does that seem sensible?
