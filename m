From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Thu, 01 Dec 2022 01:29:47 +0000
Message-ID: <192148.rc1036606007@nixpkgs.nixlore.dev>
In-Reply-To: <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1036606007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,100 @@
> [...]
> +    ln -s ${lsp4j} java/mode/org.eclipse.lsp4j.jar
> +    ln -s ${lsp4j-jsonrpc} java/mode/org.eclipse.lsp4j.jsonrpc.jar
> +    ln -s ${gson} java/mode/gson.jar
> +    unzip -qo ${jna} -d app/lib/
> +    mv app/lib/{jna-5.10.0/dist/jna.jar,}
> +    mv app/lib/{jna-5.10.0/dist/jna-platform.jar,}
> +    ln -sf ${batik}/* java/libraries/svg/library/
> +    cp java/libraries/svg/library/lib/batik-all-1.15.jar java/libraries/svg/library/batik.jar

```
tarring jdk
tar: Removing leading `/' from member names
tar: Write checkpoint 10000
tar: Write checkpoint 20000
tar: Write checkpoint 30000
tar: Write checkpoint 40000
tar: Write checkpoint 50000
cp: cannot stat 'java/libraries/svg/library/lib/batik-all-1.15.jar': No such file or directory
```
