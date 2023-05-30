From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.3 -> 2.5.4
Date: Tue, 30 May 2023 18:04:10 +0000
Message-ID: <215960.c1568854089@nixpkgs.nixlore.dev>
In-Reply-To: <215960@nixpkgs.nixlore.dev>
References: <215960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215960#issuecomment-1568854089
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I tried to build GRASS in revision before this PR was merged and I've got the same error. So GRASS must be broken for longer time now.

@imincik I cannot confirm that: My check suggests this PR indeed broke it. It passes on commit `06161f191dfe~` where commit 06161f191dfe is the one merged by this PR.

In any case, on commit 06161f191dfe (which has this PR merged), I do not get your error shown in your comment above (https://github.com/NixOS/nixpkgs/pull/215960#issuecomment-1568534590), probably because you already tried with `grass` `8.2.1` instead of `8.2.0`; for me it goes on fine with

```
checking whether to use PDAL... yes
checking for pdal-config... /nix/store/fzkglyvnwwyw239jmzwk3sgi2avzpl7a-pdal-2.5.4/bin/pdal-config
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking whether to use NetCDF... yes
```

then completes `configure` printing `  PDAL support:               yes` and fails later with:

```
Errors in:
/build/source/raster/r.in.pdal
```

---

The `Unable to locate suitable (>=1.7.1) PDAL library` you link looks a bit like https://github.com/OSGeo/grass/pull/2851#issuecomment-1444484884.

---

Some other things I don't understand is `grass`'s current code 

```
  nativeBuildInputs = [
    pkg-config bison flex makeWrapper wrapGAppsHook
    gdal geos libmysqlclient netcdf pdal
  ] ++ (with python3Packages; [ python-dateutil numpy wxPython_4_2 ]);
```

Why is e.g. `pdal` in this list of build-only dependency? It looks like a normal dependency, thus a runtime dependency that needs to be in `buildInputs`.

Investigating a bit more:

I updated to grass `8.2.1` as you did (build failure) and then cherry-picked manually https://github.com/OSGeo/grass/pull/2851 which uses `pkg-config`.
Then `pkg-config` failed to find `pdal`.
Indeed putting `preConfigure = ''pkg-config --list-all ; exit 1'';` shows that it isn't in the list.
I moved it from `nativeBuildInputs` to `buildInputs`, **then it is found**.

Then I switched back to unpatched grass `8.2.1`, and kept `pdal` in `buildInputs`. Now it complains `configure: error: *** could not find pdal-config`.

From this I determined that `pdal` needs to be in both `nativeBuildInputs` (for `pdal-config`) and `buildInputs` (because it's a runtime dependency, and [`strictDeps = true`](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies) for this package).

Once the next version of `grass` is released, we should be able to remove it from `nativeBuildInputs` because then `pdal-config` is no longer used.

I will make a according PR.
