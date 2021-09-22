From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: init at 2.0.0
Date: Wed, 22 Sep 2021 20:51:58 +0000
Message-ID: <138963.rc714302094@nixpkgs.nixlore.dev>
In-Reply-To: <138963.patch.63c3676fcfce@nixpkgs.nixlore.dev>
References: <138963@nixpkgs.nixlore.dev> <138963.patch.63c3676fcfce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138963#discussion_r714302094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sharedown/default.nix b/pkgs/tools/misc/sharedown/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    # install electron wrapper script
> +    cat > "$out/bin/Sharedown" <<EOF
> +    #!${runtimeShell}
> +    export PATH="${binPath}:\$PATH"
> +    export "PUPPETEER_EXECUTABLE_PATH=${chromium}/bin/chromium"
> +    exec "${electron}/bin/electron" "$out/share/Sharedown" "\$@"
> +    EOF
> +    chmod 755 "$out/bin/Sharedown"

Why not use makeWrapper?
