From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sun, 02 Apr 2023 00:07:37 +0000
Message-ID: <221862.rc1155215579@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1155214416@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1155214416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1155215579
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    # Copy the nemo action file
> +    mkdir -p $out/share/nemo/actions
> +    cp ${./pulsar.nemo_action} $out/share/nemo/actions/pulsar.nemo_action
> +  '';
> +
> +  desktopItems = [ desktopItem ];
> +
> +  passthru.updateScript = ./update.mjs;

There's prior art of javascript-based update-scripts. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/deno/default.nix#L87

Also the update script concerns mostly just the maintainers so as long as they can maintain it (no pun intended) it should be fine. (plus javascript isn't the biggest headache)
