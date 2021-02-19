From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.janeStreet{,_0_9_0}: join the ocamlPackages fix point, allowing overriding to work as expected
Date: Fri, 19 Feb 2021 16:08:02 +0000
Message-ID: <113696.c782172488@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696#issuecomment-782172488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I have to revert af2dbfd because `ofborg` doesn't allow any remaining `trace` messages when evaluating (which is fair).

The warnings stem from these bits:

```nix
    ppx_optcomp =
      if lib.versionOlder "4.03" ocaml.version
      then janeStreet.ppx_optcomp
      else callPackage ../development/ocaml-modules/janestreet/ppx-optcomp.nix {};
```

Alternatively we could either

* Move that into `liftJaneStreet`
* Remove the legacy versions

Which also begs the question: Should we start removing some of the _old_ janestreet stuff? Most packages in `janeStreet_0_9_0` for example fail to build by now because its dependencies use Dune 2 and their jbuild invocations have become incompatible.
