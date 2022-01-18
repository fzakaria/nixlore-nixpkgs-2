From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils.buildVscodeExtension: move unzip to nativeBuildInputs
Date: Tue, 18 Jan 2022 15:04:00 +0000
Message-ID: <155448.rc786848289@nixpkgs.nixlore.dev>
In-Reply-To: <155448.patch.efb5898a4e5d@nixpkgs.nixlore.dev>
References: <155448@nixpkgs.nixlore.dev> <155448.patch.efb5898a4e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155448#discussion_r786848289
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-utils.nix b/pkgs/misc/vscode-extensions/vscode-utils.nix
> @@ -28,7 +28,8 @@ let
>  
>      installPrefix = "share/vscode/extensions/${vscodeExtUniqueId}";
>  
> -    buildInputs = [ unzip ] ++ buildInputs;
> +    nativeBuildInputs = [ unzip ];

Probably needs

```suggestion
    nativeBuildInputs = (a.nativeBuildInputs or []) ++ [ unzip ];
```

or use a default argument in the parameter list.
