From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: init at 2.1.2
Date: Fri, 16 Jun 2023 21:58:46 +0000
Message-ID: <238105.rc1232827597@nixpkgs.nixlore.dev>
In-Reply-To: <238105.rc1232793382@nixpkgs.nixlore.dev>
References: <238105@nixpkgs.nixlore.dev> <238105.rc1232793382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238105#discussion_r1232827597
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p "$out/bin"
> +    cp -R "usr/local/share" "$out/share"
> +    chmod -R g-w "$out"
> +
> +    makeWrapper $out/share/gcm-core/git-credential-manager $out/bin/git-credential-manager \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
> +    makeWrapper $out/share/gcm-core/git-credential-manager $out/bin/git-credential-manager-core \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}

I can definitely give it a proper shot (still learning all the packaging options and features).
