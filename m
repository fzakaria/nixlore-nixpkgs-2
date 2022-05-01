From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:27:31 +0000
Message-ID: <171134.rc862475398@nixpkgs.nixlore.dev>
In-Reply-To: <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev> <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#discussion_r862475398
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
> @@ -1,9 +1,16 @@
> [...]
>    pname = "make-initrd-ng";
>    version = "0.1.0";
>  
>    src = ./make-initrd-ng;
>    cargoLock.lockFile = ./make-initrd-ng/Cargo.lock;
> +
> +  postPatch = ''
> +    substituteInPlace src/main.rs \

Oh, I meant something like `makeWrapper` or `wrapProgram`. A little less brittle that way.
