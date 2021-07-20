From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 19:27:10 +0000
Message-ID: <130824.rc673415738@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673415738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    for patch in ''${patches[@]}; do
> +        patch -p0 < "$patch"
> +    done
> +    find -type f -name \*.sh -exec chmod a+x {} \;  # Fix permissions.
> +
> +    runHook postPatch
> +  '';
> +  installPhase = ''

```suggestion
    # Fix permissions
    find -type f -name \*.sh -exec chmod a+x {} \;
  '';

  installPhase = ''
```
