From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sun, 06 Sep 2020 11:57:55 +0000
Message-ID: <97063.rc484060859@nixpkgs.nixlore.dev>
In-Reply-To: <97063.rc484059860@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev> <97063.rc484059860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#discussion_r484060859
X-GitHub-Login: sikmir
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

OK, fixed.
