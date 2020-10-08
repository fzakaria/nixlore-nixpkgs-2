From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-cursor: init at 1.6
Date: Thu, 08 Oct 2020 10:38:51 +0000
Message-ID: <100002.rc501620074@nixpkgs.nixlore.dev>
In-Reply-To: <100002.patch.7e51cfadba87@nixpkgs.nixlore.dev>
References: <100002@nixpkgs.nixlore.dev> <100002.patch.7e51cfadba87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100002#discussion_r501620074
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/find-cursor/default.nix b/pkgs/tools/X11/find-cursor/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ libX11 libXdamage libXrender libXcomposite libXext];
> +  installFlags = "PREFIX=${placeholder "out"}";
> +  postInstall = ''
> +    installManPage find-cursor.1
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''Simple XLib program to highlight the cursor position.'';

Should be using regular quotes, and descriptions should not end with a period.
```suggestion
    description = "Simple XLib program to highlight the cursor position";
```
