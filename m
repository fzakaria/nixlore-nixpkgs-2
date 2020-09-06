From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sun, 06 Sep 2020 11:48:42 +0000
Message-ID: <97063.rc484059860@nixpkgs.nixlore.dev>
In-Reply-To: <97063.patch.ac1f4a3ba160@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev> <97063.patch.ac1f4a3ba160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#discussion_r484059860
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace app/proc_globdata.pas \
> +      --replace "/usr/share/cudatext" "$out/share/cudatext" \
> +      --replace "libpython3.so" "${python3}/lib/libpython3.so"
> +
> +    # Don't check for update
> +    sed -i "2138imnuHelpCheckUpd.Enabled:=false;" app/formmain.pas

Isn't this just _too_ fragile? Maybe better to search for the function name and insert after it starts, or use a patch?
