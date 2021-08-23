From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jibri: init at 8.0-93-g51fe7a2
Date: Mon, 23 Aug 2021 09:13:00 +0000
Message-ID: <134237.rc693799524@nixpkgs.nixlore.dev>
In-Reply-To: <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
References: <134237@nixpkgs.nixlore.dev> <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134237#discussion_r693799524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,opt/jitsi/jibri,etc/jitsi/jibri}
> +    mv etc/jitsi/jibri/* $out/etc/jitsi/jibri/
> +    mv opt/jitsi/jibri/* $out/opt/jitsi/jibri/
> +
> +    # make a tiny wrapper script to launch jibri
> +    printf "#!/bin/bash\nexec ${jre_headless}/bin/java -jar $out/opt/jitsi/jibri/jibri.jar \"\$@\"\n" > $out/bin/jibri

```suggestion
    echo "#!/bin/bash\nexec ${jre_headless}/bin/java -jar $out/opt/jitsi/jibri/jibri.jar \"\$@\"" > $out/bin/jibri
```
Also I think using makeWrapper is easier here. Let me know if you need help with that.
