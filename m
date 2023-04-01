From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 01 Apr 2023 23:52:54 +0000
Message-ID: <221862.rc1155214449@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1155214449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    cp $opt/resources/pulsar.png $out/share/icons/hicolor/1024x1024/apps/pulsar.png
> +  '' + lib.optionalString withNemoAction ''
> +    # Copy the nemo action file
> +    mkdir -p $out/share/nemo/actions
> +    cp ${./pulsar.nemo_action} $out/share/nemo/actions/pulsar.nemo_action
> +  '';
> +
> +  desktopItems = [ desktopItem ];

This could be inlined
