From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] measureme: init at 10.1.1
Date: Tue, 27 Jun 2023 08:11:36 +0000
Message-ID: <238658.rc1243318646@nixpkgs.nixlore.dev>
In-Reply-To: <238658.rc1243001522@nixpkgs.nixlore.dev>
References: <238658@nixpkgs.nixlore.dev> <238658.rc1243001522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238658#discussion_r1243318646
X-GitHub-Login: t4ccer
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

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md?plain=1#L159-L167

No, even the manual says that you have to do it this way
