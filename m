From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 00:18:50 +0000
Message-ID: <243679.rc1264587091@nixpkgs.nixlore.dev>
In-Reply-To: <243679.rc1264586821@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.rc1264586821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264587091
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -1,99 +1,150 @@
> [...]
> +    in lib.optionalString doInstallCheck ''
> +      for f in "''${!outputBin}"/bin/{${binsToTest}}; do
> +        echo "Testing: $f --help"
> +        "$f" --help
> +      done
> +    '';
> +
> +    passthru = rec {

If you set up https://github.com/oxalica/nil then it'll warn you about unused recs
![image](https://github.com/NixOS/nixpkgs/assets/56650223/b0a155bb-cb99-4448-9a2e-47e13723be0e)
(i think it's nil_ls. i also have statix and deadnix in my editor)
