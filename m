From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Fri, 10 Feb 2023 07:18:28 +0000
Message-ID: <215170.rc1102364138@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1102090327@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1102090327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102364138
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +    install -D ${pname}.jar -t $out/share/java/
> +    install -d $out/bin
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +      --add-flags "-jar $out/share/java/${pname}.jar"
> +
> +    mkdir -p $out/share/mime/application
> +    cat << EOF > $out/share/mime/application/nsd.xml

> How do I test tho, if it works?

I just did `gio info file.nsd`.
