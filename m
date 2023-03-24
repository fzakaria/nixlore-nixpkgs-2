From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 24 Mar 2023 11:19:01 +0000
Message-ID: <221862.rc1147443667@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147436869@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147436869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1147443667
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${newLibpath}:$opt" \
> +      --add-needed libffmpeg.so \
> +      --add-needed libxshmfence.so.1 \
> +      --add-needed libxkbcommon.so.0 \
> +      --add-needed libxkbfile.so.1 \
> +      --add-needed libsecret-1.so.0 \
> +      $opt/pulsar

My first try at patching using `autopatchelf` always ended up with a failed patch or a broken executable. I ended up porting and fixing the `Atom` way of patching the ELF
