From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watershot: init at 0.1.2
Date: Tue, 20 Jun 2023 12:23:16 +0000
Message-ID: <238680.rc1235187275@nixpkgs.nixlore.dev>
In-Reply-To: <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
References: <238680@nixpkgs.nixlore.dev> <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238680#discussion_r1235187275
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watershot/default.nix b/pkgs/applications/misc/watershot/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/watershot \
> +      --prefix PATH : ${lib.makeBinPath [ grim ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple wayland native screenshot tool.";

```suggestion
    description = "A simple wayland native screenshot tool";
```

`meta.description` should not end with a period.
See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description and https://github.com/NixOS/nixpkgs/blob/11eb1c2bc981ae4279b5d06044ad38ec855193e4/CONTRIBUTING.md#submitting-changes
