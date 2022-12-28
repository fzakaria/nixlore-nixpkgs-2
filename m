From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repro-get: init at 0.2.1
Date: Wed, 28 Dec 2022 00:02:33 +0000
Message-ID: <207988.rc1057983469@nixpkgs.nixlore.dev>
In-Reply-To: <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
References: <207988@nixpkgs.nixlore.dev> <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207988#discussion_r1057983469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/repro-get/default.nix b/pkgs/tools/package-management/repro-get/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --fish <($out/bin/repro-get completion fish) \
> +      --zsh <($out/bin/repro-get completion zsh)
> +  '';
> +
> +  passthru.tests = {
> +    "pkg/version" = repro-get.overrideAttrs (old: {
> +      subPackages = [ "pkg/version" ];
> +      fixupPhase = "rm -rf $out && touch $out";

```suggestion
      installPhase = ''
        rm -rf $out
        touch $out
      '';
```
