From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gss: Fix typo in enable/disable-kerberos5 flag
Date: Mon, 25 Oct 2021 19:08:55 +0000
Message-ID: <142880.rc735884558@nixpkgs.nixlore.dev>
In-Reply-To: <142880.patch.4c67e16e41e2@nixpkgs.nixlore.dev>
References: <142880@nixpkgs.nixlore.dev> <142880.patch.4c67e16e41e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142880#discussion_r735884558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gss/default.nix b/pkgs/development/libraries/gss/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optional withShishi shishi;
>  
>    configureFlags = [
> -    "--${if withShishi != null then "enable" else "disable"}-kereberos5"
> +    "--${if withShishi != null then "enable" else "disable"}-kerberos5"

```suggestion
    "--${if withShishi then "enable" else "disable"}-kerberos5"
```
also this is a boolean flag which is either true or false and only null when overwriten to that.

Also the assert in line 5 with the ? null in the inputs can be removed.

Also we should convert the package to pname + version.
