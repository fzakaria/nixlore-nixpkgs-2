From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 09 Aug 2021 20:30:08 +0000
Message-ID: <131262.rc685499476@nixpkgs.nixlore.dev>
In-Reply-To: <131262.rc685103087@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.rc685103087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685499476
X-GitHub-Login: hqurve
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

Yeah, I mentioned it in the comment in the code, but I guess I should expand. Suppose it was a symlink and consider [this line](https://github.com/georgewfraser/java-language-server/blob/master/dist/launch_linux.sh#L11) in `lang_server_linux.sh`. According to my testing and [this answer](https://unix.stackexchange.com/a/234619), $0 would refer to the symlink and not the target file. Therefore, `dirname $0` would evalate to `/nix/store/...java-language-server/bin` instead of `...../java-language/server/share/java/java-language-server` and as you can see this would cause issues in the rest of the code.

Initially, I tried to symlink it but when I noticed this, I only saw two solutions, have a script like how it is done in the AUR or patch the files. I wasn't sure how to properly patch the files in a simple manner, so I resorted to a script. 

Please let me know if there is better way to solve this issue (perhaps using symlinks)
