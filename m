From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 07:38:20 +0000
Message-ID: <166537.rc841034000@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840872549@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840872549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r841034000
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -33,16 +32,19 @@
> [...]
> -    x86_64-linux = "linux-amd64";
> -    x86_64-darwin = "darwin-amd64";
> -  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +  platform = config.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  version = platform.version;
> +  name = "graalvm${javaVersion}-ce";
> +  sourcesFilename = "${name}-sources.json";
> +  sources = builtins.fromJSON (builtins.readFile (./. + "/${sourcesFilename}"));

Thanks, I'll change it.
