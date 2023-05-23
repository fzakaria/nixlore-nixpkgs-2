From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 23 May 2023 14:04:16 +0000
Message-ID: <233301.rc1202396266@nixpkgs.nixlore.dev>
In-Reply-To: <233301.patch.c4e48ded591c@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev> <233301.patch.c4e48ded591c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#discussion_r1202396266
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -130,81 +191,169 @@ in
> [...]
> -    ++ lib.optionals (srcRepo || withMacport) [ texinfo ]
> -    ++ lib.optionals srcRepo [ autoreconfHook ]
> -    ++ lib.optional (withPgtk || withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ]
> +  ++ lib.optionals withMacport [

```suggestion
  ] ++ lib.optionals withMacport [
```
