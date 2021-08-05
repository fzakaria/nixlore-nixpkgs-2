From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Thu, 05 Aug 2021 14:35:56 +0000
Message-ID: <131262.rc683514232@nixpkgs.nixlore.dev>
In-Reply-To: <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r683514232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    cp -r dist/*${platform}* $out/share/java/java-language-server
> +
> +    ${lib.strings.optionalString (linkBinName != null && platform != "windows")
> +    ''
> +      mkdir -p $out/bin
> +      # a link is not used as lang_server_${platform}.sh makes use of "dirname $0" to access other files
> +      cat << _EOF > $out/bin/${linkBinName}
> +      #!/usr/bin/env bash

This should probably use runtimeShell.
