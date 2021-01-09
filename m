From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 09 Jan 2021 08:47:19 +0000
Message-ID: <99330.rc554311560@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r554311560
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # e.g. org.eclipse.equinox.launcher_1.5.800.v20200727-1323.jar
> +    launcher="$(ls $out/share/java/plugins/org.eclipse.equinox.launcher_* | sort -V | tail -n1)"
> +
> +    # jdt-language-server needs to write to the config location, so we create a temp
> +    # directory each time and copy the config_{linux,mac}/ folders there
> +    runtime_dir=''${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server
> +
> +    makeWrapper ${jdk}/bin/java $out/bin/jdt-language-server \

IMO, just using `makeWrapper` make the binary too inflexible, I'd prefer to have a wrapper where I can override some of the values (e.g.: log level). My attempt for such wrapper: https://github.com/NixOS/nixpkgs/pull/107424/files#diff-cf18665ca6814490f3609b1c0c15fad90da2fd9e4d2867619e1f48ba92f2bd59
