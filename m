From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Sun, 20 Feb 2022 15:20:28 +0000
Message-ID: <160417.rc810641541@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc810170505@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc810170505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810641541
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
> +    sha256 = "0y0vhxwn1cl0y1gjm5fad5zndb4v448mqcksbmmskpgg73h4wn9j";
>    };
>  
> -  patches = [ ./disable_updates.patch ];
> -  postPatch = ''
> -    sed -i -e 's/CODE_SIGN_IDENTITY = "Developer ID Application"/CODE_SIGN_IDENTITY = ""/g' ./iTerm2.xcodeproj/project.pbxproj
> -  '';
> +  nativeBuildInputs = with pkgs; [ autoPatchelfHook unzip ];

`autoPatchelfHook` is not needed for darwin binaries since they use the Mach-O file format and not ELF. So I would remove it but I am no expert here.
