From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Fri, 10 Feb 2023 15:42:24 +0000
Message-ID: <215170.rc1102917878@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1102090327@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1102090327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102917878
X-GitHub-Login: auroraanna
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

> I tested it by commiting the new path, rebasing onto upstream/nixos-unstable and then temorarily setting the nixpkgs input in my flake.nix to my local nixpkgs clone. Maybe there is a cleaner way, but idk.

Ok, so I did that too and it works now. I am not content with the mime type not working when Structorizer is installed in the nix profile.
