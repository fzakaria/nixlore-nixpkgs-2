From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2023-07-04
Date: Sat, 08 Jul 2023 15:36:38 +0000
Message-ID: <241586.c1627382021@nixpkgs.nixlore.dev>
In-Reply-To: <241586@nixpkgs.nixlore.dev>
References: <241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241586#issuecomment-1627382021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see [`umfpack_dl_solve`](https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/UMFPACK/Include/umfpack_solve.h?rgh-link-date=2023-07-08T15%3A02%3A02Z#L23) in suitesparse 5.13.0 but not sure why darwin fails [on the change](https://gitlab.gnome.org/GNOME/gegl/-/commit/2348b571e4ec4c4549fa34906e3076dca6231d21)

Good catch. I must have missed the change. It looks like the symbol is in a different header:

```ShellSession
$ rg umfpack_dl_solve result-dev
result-dev/include/umfpack_solve.h
```

But the `result-dev/include/umfpack.h` includes `umfpack_solve.h` without any extra conditionals so I would expect it to just work.

`git diff --no-index $(nix-build -A suitesparse.dev) $(nix-build --system aarch64-darwin -A suitesparse.dev)` does not report any changes other than store path.

So it is weird that we get the following on Linux:

```
Header "umfpack.h" has symbol "umfpack_dl_solve" : YES 
Header "suitesparse/umfpack.h" has symbol "umfpack_dl_solve" : NO 
```

While the following on Nix darwin:

```
Header "umfpack.h" has symbol "umfpack_dl_solve" : NO
Header "suitesparse/umfpack.h" has symbol "umfpack_dl_solve" : NO
```

Would be nice to get hands on `/build/gegl-0.4.46/build/meson-logs/meson-log.txt`.
