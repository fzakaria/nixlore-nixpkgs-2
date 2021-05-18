From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.25 -> 6.28
Date: Tue, 18 May 2021 08:58:07 +0000
Message-ID: <118061.rc634183803@nixpkgs.nixlore.dev>
In-Reply-To: <118061.patch.bafeb2034634@nixpkgs.nixlore.dev>
References: <118061@nixpkgs.nixlore.dev> <118061.patch.bafeb2034634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118061#discussion_r634183803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -8,18 +8,20 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_x86_64.tar.xz";
> -    sha256 = "0i1idlr4ar28wvwcvwn9hqzb63kki1x1995cr87a9slxfa7zcshb";
> +    hash = "sha256-6zHZK1ZYVSuCwZFWiBNJWhlk7Sau/paw+FMAaiVJHbg=";
>    };
>  
>    nativeBuildInputs = [ autoPatchelfHook makeWrapper ];

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
    xdg-utils # Required for desktop integration
    which
  ];
```

they are used in install-reaper.sh.
