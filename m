From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Tue, 23 Feb 2021 22:19:26 +0000
Message-ID: <114151.rc581431226@nixpkgs.nixlore.dev>
In-Reply-To: <114151.patch.d327ac13f03e@nixpkgs.nixlore.dev>
References: <114151@nixpkgs.nixlore.dev> <114151.patch.d327ac13f03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114151#discussion_r581431226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -77,9 +84,8 @@ stdenv.mkDerivation (removeAttrs ({
>  (optionalAttrs setCOQBIN { COQBIN = "${coq}/bin/"; }) //
>  (optionalAttrs (!args?installPhase && !args?useMelquiondRemake) {
>    installFlags =
> -    [ "${var-coqlib-install}=$(out)/lib/coq/${coq.coq-version}/" ] ++
> -    optional (match ".*doc$" (args.installTargets or "") != null)
> -      "DOCDIR=$(out)/share/coq/${coq.coq-version}/" ++
> +    [ "DESTDIR=$(out)" ] ++ [ coqlib-flag ]++

```suggestion
    [ "DESTDIR=$(out)" ] ++ [ coqlib-flag ] ++
```
