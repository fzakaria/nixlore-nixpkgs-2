From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Tue, 16 Nov 2021 10:51:32 +0000
Message-ID: <145754.rc750144904@nixpkgs.nixlore.dev>
In-Reply-To: <145754.rc749498308@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.rc749498308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r750144904
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -28,8 +33,16 @@ appimageTools.wrapType2 rec {
>      p.xorg.libxkbfile
>    ];
>  
> -  # Strip version from binary name.
> -  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";
> +  extraInstallCommands = ''
> +    # Strip version from binary name.

Definitely, but the comment doesn't talk about stripping the binary though. Looks like a regular string operation, e.g.

 ```python
>>> "binary-version".strip("-version")
'binary'
```

I'm fine changing this if you insist.
