From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Tue, 10 May 2022 22:10:31 +0000
Message-ID: <163964.rc869717385@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r869717385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/strictdoc/default.nix b/pkgs/applications/science/engineering/strictdoc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    description = "Software requirements specification tool";
> +    homepage = "https://github.com/strictdoc-project/strictdoc";
> +    changelog = "https://github.com/strictdoc-project/strictdoc/releases";
> +    license = licenses.asl20;
> +    # watchdog is broken for darwin-x86_64
> +    # https://github.com/NixOS/nixpkgs/issues/113777.
> +    # builds on darwin-aarch64.
> +    broken = with stdenv; isDarwin && !isAarch64;

```suggestion
    broken = with stdenv; isDarwin && x86_64;
```
