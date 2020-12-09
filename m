From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Wed, 09 Dec 2020 19:01:48 +0000
Message-ID: <106453.rc539567963@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r539567963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/etc/clamav-unofficial-sigs
> +    mkdir -p $out/bin
> +
> +    cp clamav-unofficial-sigs.sh $out/bin

```suggestion
    cp clamav-unofficial-sigs $out/bin
```

Executables under /bin should not have extensions like .sh or .py.
