From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: fix build for darwin
Date: Tue, 06 Jul 2021 15:11:01 +0000
Message-ID: <129447.rc664646208@nixpkgs.nixlore.dev>
In-Reply-To: <129447.patch.e0cda3708af3@nixpkgs.nixlore.dev>
References: <129447@nixpkgs.nixlore.dev> <129447.patch.e0cda3708af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129447#discussion_r664646208
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
> @@ -26,7 +26,7 @@ buildGoPackage rec {
>    postInstall = ''
>      echo "complete -C $out/bin/vault vault" > vault.bash
>      installShellCompletion vault.bash
> -
> +  '' + lib.optionalString (!stdenv.isDarwin) ''

```suggestion
  '' + lib.optionalString stdenv.isLinux ''
```
