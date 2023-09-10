From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Sun, 10 Sep 2023 09:04:39 +0000
Message-ID: <254214.rc1320728443@nixpkgs.nixlore.dev>
In-Reply-To: <254214.r1618779254@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.r1618779254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1320728443
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jetbrains/youtrack/default.nix b/pkgs/servers/jetbrains/youtrack/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      for path in "backups" "conf" "data" "logs" "temp"
> +      do
> +        rm -rf $out/app/$path
> +        ln -s ${baseStatePath}/${baseVersion}/$path $out/app/$path
> +      done
> +
> +      makeWrapper "$out/app/bin/youtrack.sh" "$out/bin/youtrack" \
> +        --prefix PATH : "$out/libexec/app:${lib.makeBinPath [ jdk17 gawk ]}" \

I only add `gawk` to $PATH, no need to add jdk17 and $out/libexec (which doesn't exist in the first place)
