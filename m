From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 02:31:49 +0000
Message-ID: <227890.rc1174727090@nixpkgs.nixlore.dev>
In-Reply-To: <227890.patch.5d10e9d24cce@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev> <227890.patch.5d10e9d24cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#discussion_r1174727090
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-jNhiwyz6iVSLlvMNjI689TwQYuEvTJ+QaPvvDQ4UOwc=";
> +  };
> +
> +  patches = [
> +    # Disable swagger PostBuild, I couldn't get it to run
> +    ./disable-swagger.diff

`buildDotnetModule` does release build by default, so `swagger` is disabled even without patching, I think.
