From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Wed, 17 Mar 2021 08:19:32 +0000
Message-ID: <99233.rc595797353@nixpkgs.nixlore.dev>
In-Reply-To: <99233.rc530017271@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.rc530017271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r595797353
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mv ./* $out/opt
> +
> +    makeWrapper $out/opt/Skipper $out/bin/skipper \
> +      --prefix LD_LIBRARY_PATH : ${makeLibraryPath runtimeDependencies}
> +  '';
> +
> +  postFixup = ''
> +    wrapQtApp $out/opt/Skipper

I tried to remote it, but when I start the package, it fails to launch with the following error:

```
##WARNING: Library libxcb-xinerama.so.0 is missing on your system. Please install it by using 'sudo apt-get install libxcb-xinerama0'
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    28569 abort (core dumped)  skipper
```

With the postFixup, everything works well. Do you know why?
