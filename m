From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Thu, 01 Sep 2022 21:25:41 +0000
Message-ID: <188890.rc961115825@nixpkgs.nixlore.dev>
In-Reply-To: <188890.rc959928872@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.rc959928872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r961115825
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postInstall = ''
> +    # Create a wrapper capable of starting it
> +    makeWrapper $out/tmcbeans/bin/tmcbeans $out/bin/tmcbeans\
> +      --prefix PATH : ${lib.makeBinPath [ jdk which ]} \
> +      --prefix JAVA_HOME : ${jdk.home} \
> +      --add-flags "--jdkhome ${jdk.home} \
> +      --add-flags "-J-Dawt.useSystemAAFontSettings=on" \

Yes, to pass the options to the JVM the program itself runs in.
