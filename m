From: "k4leg" <k4leg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 20:35:05 +0000
Message-ID: <130824.rc673473382@nixpkgs.nixlore.dev>
In-Reply-To: <130824.rc673415738@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.rc673415738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673473382
X-GitHub-Login: k4leg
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

I don't know why but without this part 1-st patch (`sanitize.patch`) doesn't apply.
```bash
for patch in ''${patches[@]}; do
    patch -p0 < "$patch"
done
```
