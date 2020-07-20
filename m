From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 20:50:01 +0000
Message-ID: <93365.rc457683404@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457683404
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  toTOML = name: value: runCommandNoCC name {
> +    nativeBuildInputs = [ remarshal ];
> +    value = builtins.toJSON value;
> +    passAsFile = [ "value" ];
> +  } ''
> +    mkdir $out
> +    json2toml "$valuePath" "$out/${name}"
> +  '';

@Ma27 This generates the TOML from the Nix attrset now.
I default the value in the function definition above.
`spacevim_config ? import ./init.nix`
