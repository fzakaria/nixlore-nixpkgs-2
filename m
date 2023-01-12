From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Thu, 12 Jan 2023 17:38:56 +0000
Message-ID: <208964.rc1068417095@nixpkgs.nixlore.dev>
In-Reply-To: <208964.rc1068227873@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.rc1068227873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1068417095
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ESBUILD_BINARY_PATH = "${lib.getExe esbuild'}";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/kaufkauflist $out/share/pocketbase
> +    cp -vr build/* $out/share/kaufkauflist/
> +    cp -v pb_schema.json $out/share/pocketbase/

You said that I should expose the database schema somewhere and @artemislena who wants to use this package agrees. The difference to not including it isn't that big since you can't automate importing the schema yet. Lets just leave it like this.
