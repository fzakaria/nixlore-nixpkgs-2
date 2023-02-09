From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 22:30:01 +0000
Message-ID: <215170.rc1102090327@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102090327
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

```suggestion
    cat << EOF > $out/share/mime/packages/structorizer.xml
```
I found out that apperently, mime-types provided by packages are supposed to go under mime/packages. Based on what I've seen by other packages so far, I'd suggest to name the file `structorizer.xml`, but keep the mimetype as application/nsd.

I tested it by commiting the new path, rebasing onto upstream/nixos-unstable and then temorarily setting the nixpkgs input in my `flake.nix` to my local nixpkgs clone. Maybe there is a cleaner way, but idk.

It correctly installed the xml-file to `/run/current-system/sw/share/mime/packages/nsd.xml`, but didn't work right away. I ran `update-mime-database /run/current-system/sw/share/mime` and it gave me some error-messages, which I fixed by modifiying the xml file. Now i got it to work.
