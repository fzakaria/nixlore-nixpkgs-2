From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 0.3.0 -> 0.4.0
Date: Sun, 28 Feb 2021 13:38:21 +0000
Message-ID: <114520.rc584296889@nixpkgs.nixlore.dev>
In-Reply-To: <114520.patch.09caeaeb3d93@nixpkgs.nixlore.dev>
References: <114520@nixpkgs.nixlore.dev> <114520.patch.09caeaeb3d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114520#discussion_r584296889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/alass/default.nix b/pkgs/applications/video/alass/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-6CVa/ypz37bm/3R0Gi65ovu4SIwWcgVde3Z2W1R16mk=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/alass-cli" --prefix PATH : "${ffmpeg}/bin"

```suggestion
    wrapProgram "$out/bin/alass-cli" --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}
```
