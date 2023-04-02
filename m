From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Sun, 02 Apr 2023 00:18:57 +0000
Message-ID: <186127.rc1155216375@nixpkgs.nixlore.dev>
In-Reply-To: <186127.patch.4e72d111e925@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev> <186127.patch.4e72d111e925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#discussion_r1155216375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/raspa/default.nix b/pkgs/applications/science/molecular-dynamics/raspa/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      exampleDirWritable="$(basename "$exampleDir")"
> +      cp -rT "$exampleDir" "./$exampleDirWritable"
> +      chmod u+rw -R "$exampleDirWritable"
> +      cd "$exampleDirWritable"
> +      ${raspa}/bin/simulate
> +      touch "$out"
> +    '';
> +

passthru is usually put before meta
