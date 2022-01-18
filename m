From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Tue, 18 Jan 2022 19:16:55 +0000
Message-ID: <155146.rc787073090@nixpkgs.nixlore.dev>
In-Reply-To: <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r787073090
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    alsa-lib
> +    libgccjit
> +    autoPatchelfHook
> +    makeWrapper
> +    dpkg
> +    copyDesktopItems
> +    jdk11 # only for unpacking .jar.pack files
> +  ];

Some of these are libraries/programs that need to be linked for runtime, please separate those into `buildInputs`. For help you can use `strictDeps` and searching where they are in the rest of nixpkgs
