From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-shell-color-scripts: init at unstable-2022-02-22
Date: Mon, 13 Jun 2022 01:30:03 +0000
Message-ID: <176756.rc895265897@nixpkgs.nixlore.dev>
In-Reply-To: <176756.patch.2ba52d316c66@nixpkgs.nixlore.dev>
References: <176756@nixpkgs.nixlore.dev> <176756.patch.2ba52d316c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176756#discussion_r895265897
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out/opt/shell-color-scripts/
> +    cp -r colorscripts $out/opt/shell-color-scripts/colorscripts
> +    chmod +x colorscript.sh
> +    cp colorscript.sh $out/bin/colorscript
> +    substituteInPlace $out/bin/colorscript \
> +      --replace "/opt/shell-color-scripts/colorscripts" "$out/opt/shell-color-scripts/colorscripts"
> +    wrapProgram $out/bin/colorscript \
> +      --prefix PATH : ${lib.makeBinPath [ runtimeShell ]}

Is there any reason to use it, after all? Reading the script, I have found no reason to call Bash or any runtime shell into its PATH.
