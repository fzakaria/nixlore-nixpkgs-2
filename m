From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 09 Aug 2021 20:35:02 +0000
Message-ID: <131262.rc685502365@nixpkgs.nixlore.dev>
In-Reply-To: <131262.rc685103087@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.rc685103087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685502365
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    # a link is not used as lang_server_${platform}.sh makes use of "dirname $0" to access other files
> +    cat << _EOF > $out/bin/java-language-server
> +    #!${runtimeShell}
> +    $out/share/java/java-language-server/lang_server_${platform}.sh "\$@"
> +    _EOF
> +    chmod +x $out/bin/java-language-server

Doh, I should have read more closely :).

*perhaps* [wrapProgram](https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram)/[makeWrapper](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) might be slightly nicer, but that's a matter of taste.
