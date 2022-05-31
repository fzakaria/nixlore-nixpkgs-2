From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 31 May 2022 02:02:18 +0000
Message-ID: <137003.rc885146976@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r885146976
X-GitHub-Login: SuperSandro2000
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

Please don't substitute pname in every possible location. This just makes the code harder to read.
