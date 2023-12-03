From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 19:05:22 +0000
Message-ID: <243238.rc1413184271@nixpkgs.nixlore.dev>
In-Reply-To: <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev> <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#discussion_r1413184271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
> @@ -1,59 +1,111 @@
> [...]
> +      (nativeWrapperToReplaceFormat { depname = "Stb"; })
> +      (nativeWrapperToReplaceFormat {
> +        depname = "Vorbis";
> +        buildInputs = [
> +          libogg
> +          libvorbis
> +        ];
> +      })

```suggestion
      (nativeWrapperToReplaceFormat { depname = "Vorbis"; buildInputs = [ libogg libvorbis ]; })
```
lets make this as compact as the others
