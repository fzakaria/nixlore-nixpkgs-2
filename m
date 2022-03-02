From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.10.0 -> 0.10.1
Date: Wed, 02 Mar 2022 18:21:38 +0000
Message-ID: <162289.rc817977920@nixpkgs.nixlore.dev>
In-Reply-To: <162289.patch.8cef0ed59efc@nixpkgs.nixlore.dev>
References: <162289@nixpkgs.nixlore.dev> <162289.patch.8cef0ed59efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162289#discussion_r817977920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -54,16 +54,17 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "alacritty";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-eVPy47T2wcsN7NxtwMoyuC6loBVXsoJjJ/2q31i3vxQ=";
> +    # Use commit hash as v0.10.1 brings github error: "the given path has multiple possibilities"
> +    rev = "2844606db8201d40462a01b29299ac3c5a52c523";

```suggestion
    rev = "refs/tags/v${version}";
```
