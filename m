From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_ocamlPackages.duration:_0.2.0_=E2=86=92_0.2.1?=
Date: Tue, 14 Mar 2023 10:06:34 +0000
Message-ID: <220543.rc1135298062@nixpkgs.nixlore.dev>
In-Reply-To: <220543.patch.629c0fbcad21@nixpkgs.nixlore.dev>
References: <220543@nixpkgs.nixlore.dev> <220543.patch.629c0fbcad21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220543#discussion_r1135298062
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-time/unix.nix b/pkgs/development/ocaml-modules/mirage-time/unix.nix
> @@ -1,11 +1,12 @@
> -{ buildDunePackage, fetchurl, mirage-time, ocaml_lwt, duration }:
> +{ buildDunePackage, fetchurl, mirage-time, lwt, duration }:

```suggestion
{ buildDunePackage, fetchurl, mirage-time, duration }:
```
lwt is at arguments but not added to `propagatedBuildInputs`.

https://github.com/ocaml/opam-repository/blob/master/packages/mirage-time-unix/mirage-time-unix.3.0.0/opam#L24

I get that this package will inherit `lwt` (indirectly) from `mirage-time`. Both ways will obviously work. But is there an ideal way to package this? Should we be listing all dependencies or relying on indirect dependencies?
