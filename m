From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Tue, 17 May 2022 13:11:31 +0000
Message-ID: <166813.rc874795159@nixpkgs.nixlore.dev>
In-Reply-To: <166813.rc858127374@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.rc858127374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r874795159
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +    nativeBuildInputs = [ makeWrapper ];
> +    buildInputs = [ stdenv.cc.cc.lib nodejs ];
> +    dontBuild = true;
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/opt/replay-node-cli
> +      cp -r * $out/opt/replay-node-cli
> +      makeWrapper $out/opt/replay-node-cli/bin/replay-node \

I was generally having problems with `nix-env -i` with some packages that had conflicting paths. As replay packages a firefox and might have file conflicts there, I moved each of those packages into `/opt/${pname}` to prevent conflicts like that.
