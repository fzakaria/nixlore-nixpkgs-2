From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Fri, 10 Feb 2023 00:08:45 +0000
Message-ID: <215170.rc1102149848@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1102090327@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1102090327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102149848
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

> I ran update-mime-database /run/current-system/sw/share/mime and it gave me some error-messages, which I fixed by modifiying the xml file. Now i got it to work.

I can't update the db or edit the XML file:
```bash
> update-mime-database /run/current-system/sw/share/mime
I/O error : Read-only file system
I/O error : Read-only file system
Failed to write XML file; For permission problems, try rerunning as root
```
```bash
> chmod +w -R /run/current-system/sw/share/mime
…
chmod: changing permissions of '/run/current-system/sw/share/mime/version': Read-only file system
```
