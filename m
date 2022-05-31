From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 31 May 2022 08:41:02 +0000
Message-ID: <137003.rc885365081@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc885146976@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc885146976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r885365081
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +    substituteInPlace usr/share/${pname}/${pname}.sh \
> +      --replace "exec java" "exec ${jdk11}/bin/java"
> +
> +    mkdir -p $out/{share,bin}
> +    mv usr/share/${pname} $out/share/
> +    mv etc $out/
> +    ln -s $out/share/${pname}/${pname}.sh $out/bin/${pname}

Alright, will change that.
