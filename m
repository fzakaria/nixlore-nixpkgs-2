From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 15:17:35 +0000
Message-ID: <101034.rc507837195@nixpkgs.nixlore.dev>
In-Reply-To: <101034.patch.91358d4c50d8@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.patch.91358d4c50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507837195
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m0755 server.py $out/bin/hydrus-server
> +    install -m0755 client.py $out/bin/hydrus-client
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';

avoid double wrapping
```suggestion
  dontWrapQtApps = true;
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```
