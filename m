From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:08:46 +0000
Message-ID: <221862.rc1141043925@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141043925
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      # Rebuild app.asar and clean up
> +      asar pack ./app $opt/resources/app.asar
> +      rm -rf ./app
> +    fi
> +
> +    gappsWrapperArgs+=(
> +      # needed for gio executable to be able to delete files
> +      --prefix "PATH" : "${glib.bin}/bin"

```suggestion
      --prefix "PATH" : "${lib.makeBinPath [ glib ]}"
```
