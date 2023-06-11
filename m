From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sun, 11 Jun 2023 21:38:20 +0000
Message-ID: <237183.rc1225933589@nixpkgs.nixlore.dev>
In-Reply-To: <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev> <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#discussion_r1225933589
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +      mkdir -p $out/bin
> +      makeWrapper ${jre}/bin/java $out/bin/atlauncher \
> +        --add-flags "-jar $src --working-dir=\$HOME/.atlauncher" \
> +        --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" ${
> +            if withSteamRun

There is a lib function for that. I think it's `lib.optionalString` or something like that
