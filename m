From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Wed, 02 Feb 2022 12:51:44 +0000
Message-ID: <157654.rc797572889@nixpkgs.nixlore.dev>
In-Reply-To: <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r797572889
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  version = "2021-1-31";
> +  pname = "levuaska-gtk-theme";
> +
> +  src = fetchFromGitHub {
> +    owner = "selene57";
> +    repo = "levuaska-gtk-theme";

```suggestion
    repo = pname;
```
This is pretty common across Nixpkgs. You have to change
```nix
stdenv.mkDerivation {
```
to
```nix
stdenv.mkDerivation rec {
```
for this to work.
