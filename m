From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] func: init at 3.0.3568
Date: Tue, 13 Jul 2021 21:42:30 +0000
Message-ID: <130069.rc669130575@nixpkgs.nixlore.dev>
In-Reply-To: <130069.patch.e435736deeb2@nixpkgs.nixlore.dev>
References: <130069@nixpkgs.nixlore.dev> <130069.patch.e435736deeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130069#discussion_r669130575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" "$out/bin/func"
> +    chmod +x $out/bin/func
> +    chmod +x $out/bin/gozip
> +    find $out/bin -type f -name "*.so" -exec patchelf --set-rpath "${libPath}" {} \;
> +    wrapProgram "$out/bin/func" --prefix LD_LIBRARY_PATH : ${libPath}
> +  '';
> +  dontStrip = true;

Why not?
