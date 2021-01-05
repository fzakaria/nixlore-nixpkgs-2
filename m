From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: Updated definitions of CRAN and Bioc packages.
Date: Tue, 05 Jan 2021 02:29:33 +0000
Message-ID: <108268.c754345452@nixpkgs.nixlore.dev>
In-Reply-To: <108268@nixpkgs.nixlore.dev>
References: <108268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108268#issuecomment-754345452
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added @SuperSandro2000's Darwin patch and also fixed a bug with the `data_table` override in `default.nix`. The override had a `postInstall` step

```
postInstall = "mv $out/library/data.table/libs/{data.table,datatable}.so";
```

but after the package bump, `data.table.so` was already called `datatable.so` and the `mv` command would fail, so I removed that line.

I only caught the problem with `data_table` because it caused `nix-shell generate-shell.nix` to fail. Is there some kind of test I should run to check other R packages don't have similar problems?

Also, for context, I'm doing this bump now because I'm trying to fix the R Arrow package (#81761). I got a fix for that running locally, but found that I needed to bump the R packages so that the R Arrow package has the same version as the C++ Arrow library in Nixpkgs. But it also seems good to have more up to date package definitions anyway.
