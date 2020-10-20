From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: add passthru.tests
Date: Tue, 20 Oct 2020 14:51:34 +0000
Message-ID: <101126.rc508577312@nixpkgs.nixlore.dev>
In-Reply-To: <101126.patch.0d40739acf2d@nixpkgs.nixlore.dev>
References: <101126@nixpkgs.nixlore.dev> <101126.patch.0d40739acf2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101126#discussion_r508577312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/test-local-relay.nix b/pkgs/tools/networking/croc/test-local-relay.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, croc }:
> +
> +stdenv.mkDerivation {
> +  name = "croc-test-local-relay";
> +  meta.timeout = 10;

```suggestion
  meta.timeout = 300;
```

I'm sure 10s is enough for a slow machine but I'd rather add some margin to make sure no false negatives occur, even on a heavily loaded slow machine.
