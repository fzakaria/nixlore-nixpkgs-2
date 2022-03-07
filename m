From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haste-server: init at 3dcc43578b99dbafac35dece9d774ff2af39e8d0
Date: Mon, 07 Mar 2022 13:55:21 +0000
Message-ID: <162509.rc820725276@nixpkgs.nixlore.dev>
In-Reply-To: <162509.rc820645234@nixpkgs.nixlore.dev>
References: <162509@nixpkgs.nixlore.dev> <162509.rc820645234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162509#discussion_r820725276
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/haste-server/default.nix b/pkgs/servers/haste-server/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      }));
> +    in
> +    ''
> +      runHook postInstall
> +
> +      mkdir -p $out/share
> +      cp -ra . $out/share/haste-server
> +      cp -ra ${nodeDependencies}/lib/node_modules $out/share/haste-server/node_modules

We'd have two derivations then that would need to be pulled from cache. Not sure if we want this or instead just merge it into one.
