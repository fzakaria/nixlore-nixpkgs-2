From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repro-get: init at 0.2.1
Date: Tue, 27 Dec 2022 17:40:44 +0000
Message-ID: <207988.rc1057815842@nixpkgs.nixlore.dev>
In-Reply-To: <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
References: <207988@nixpkgs.nixlore.dev> <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207988#discussion_r1057815842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/repro-get/default.nix b/pkgs/tools/package-management/repro-get/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      --fish <($out/bin/repro-get completion fish) \
> +      --zsh <($out/bin/repro-get completion zsh)
> +  '';
> +
> +  passthru.tests = {
> +    # The pkg/version test requires internet access, so allow it to be ran in a
> +    # fixed-output-derivation in passthru
> +    "pkg/version" = repro-get.overrideAttrs (old: {

```suggestion
    "pkg-version" = repro-get.overrideAttrs (old: {
```

Nix silently rejects some attrs
 - https://github.com/NixOS/nix/issues/3088
