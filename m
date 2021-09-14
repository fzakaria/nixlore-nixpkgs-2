From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.maven: add basic config to add package and set env variables
Date: Tue, 14 Sep 2021 12:25:24 +0000
Message-ID: <137323.rc708214104@nixpkgs.nixlore.dev>
In-Reply-To: <137323.rc707903989@nixpkgs.nixlore.dev>
References: <137323@nixpkgs.nixlore.dev> <137323.rc707903989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137323#discussion_r708214104
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/maven.nix b/nixos/modules/programs/maven.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      variables = rec {
> +        M2 = "${M2_HOME}/bin";
> +        M2_HOME = "${cfg.package}/maven";

`M2_HOME` is like `JAVA_HOME` it points to the root of the package.

<https://askubuntu.com/a/1052205>

Setting `M2_HOME` is not necessary but certain tools still use it for example IntelliJ.
