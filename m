From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Fri, 10 Feb 2023 07:30:50 +0000
Message-ID: <215170.rc1102377915@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1102090327@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1102090327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102377915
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

> I can't update the db or edit the XML file:

Okay, maybe I wasn't concise enough, so i'll just reelaborate:

On a normal linux system, a package would install it's xml file under `/usr/share/mime` and then you'd have to run `update-mime-database`. That will rebuild the mime cache by rewriting the binary file `/usr/share/mime/mime.cache`, and as a neat bonus, emit some error-messages if some of the xml files aren't valid. On NixOS however, `/run/current-system/sw/share/mime` is read-only, so you can't rebuild the mime cache or edit the xml-files directly. When you rebuild NixOS, it'll symlink together all your packages and then rebuild the mime cache for you.

When I said "modify the xml file", I meant: "modify the heredoc that is written to the xml file". And once you've done and your xml is valid, you won't have to run `update-mime-database`, NixOS will do that for you on rebuild. I just used it for debugging.
