From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] measureme: init at 10.1.1
Date: Tue, 27 Jun 2023 00:52:35 +0000
Message-ID: <238658.rc1243001522@nixpkgs.nixlore.dev>
In-Reply-To: <238658.patch.0cf9f4674b82@nixpkgs.nixlore.dev>
References: <238658@nixpkgs.nixlore.dev> <238658.patch.0cf9f4674b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238658#discussion_r1243001522
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/measureme/default.nix b/pkgs/development/tools/rust/measureme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "analyzeme-9.2.0" = "sha256-YOZiux4ouWBToGFx0+fiqjcyrnSjwc+8Qfi2rLGT/18=";
> +    };
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

Why do we need this step? Isn't this already covered by L15?
```nix
    lockFile = ./Cargo.lock;
```
