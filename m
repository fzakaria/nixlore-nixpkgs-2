From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Fri, 18 Feb 2022 16:46:48 +0000
Message-ID: <160417.rc810170505@nixpkgs.nixlore.dev>
In-Reply-To: <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810170505
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nativeBuildInputs = [ autoPatchelfHook unzip ];
```
