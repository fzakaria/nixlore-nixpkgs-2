From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: add passthru.tests
Date: Tue, 20 Oct 2020 14:19:11 +0000
Message-ID: <101126.rc508549733@nixpkgs.nixlore.dev>
In-Reply-To: <101126.patch.0d40739acf2d@nixpkgs.nixlore.dev>
References: <101126@nixpkgs.nixlore.dev> <101126.patch.0d40739acf2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101126#discussion_r508549733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/test-local-relay.nix b/pkgs/tools/networking/croc/test-local-relay.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "croc-test-local-relay";
> +  meta.timeout = 10;
> +  buildCommand = ''
> +          HOME=$(mktemp -d)
> +          # start a local relay
> +          timeout --preserve-status 5s ${croc}/bin/croc relay --ports 11111,11112 &

This timeout kills the relay after 5s. Is that necessary?
