From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: support cross compilation by only conditionally running tests
Date: Fri, 17 Mar 2023 02:54:00 +0000
Message-ID: <221310.rc1139615373@nixpkgs.nixlore.dev>
In-Reply-To: <221310.patch.be1280ceea8d@nixpkgs.nixlore.dev>
References: <221310@nixpkgs.nixlore.dev> <221310.patch.be1280ceea8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221310#discussion_r1139615373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
> @@ -32,7 +39,13 @@ buildGoModule rec {
> [...]
> -    make
> +    make browserpass
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    make test
> +    runHook postCheck

```suggestion
  buildFlags = [ "browserpass" ];
  checkTarget = "test";
```
