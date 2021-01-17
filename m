From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Sun, 17 Jan 2021 21:37:59 +0000
Message-ID: <107424.rc559242122@nixpkgs.nixlore.dev>
In-Reply-To: <107424.rc558841680@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev> <107424.rc558841680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#discussion_r559242122
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-ls/default.nix b/pkgs/development/tools/jdt-ls/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    let
> +      # There are config_ss_* directories too, use them to run the lightweight
> +      # version, see
> +      # https://github.com/eclipse/eclipse.jdt.ls/wiki/Running-the-lightweight-syntax-language-server
> +      config-path = if stdenv.isDarwin then "config_mac" else "config_linux";
> +    in
> +    ''
> +      JARs_dir=$out/share/plugins

I think it doesn't matter, they just need to be in the same directory. Did you pick `share/java/plugins` for a specific reason?
In the `config.ini` file, we have something like this: `osgi.bundles=reference\:file\:....jar` As I understood it, that jars are relative to the launcher jar, the one in the `java ... -jar file.jar` command
