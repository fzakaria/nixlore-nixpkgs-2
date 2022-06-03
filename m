From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Fri, 03 Jun 2022 19:13:17 +0000
Message-ID: <175998.rc889262897@nixpkgs.nixlore.dev>
In-Reply-To: <175998.rc888573074@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.rc888573074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r889262897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -61,7 +62,11 @@ stdenv.mkDerivation rec {
>      libgudev
>    ];
>  
> -  mesonFlags = [ "-Dgtk_doc=true" "-Dman=true" ];
> +  mesonFlags = [
> +    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> +    "-Dman=true"
> +    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"

Yeah, without introspection, the library cannot be used from languages like Python or JavaScript (well there is always manual FFI – but hopefully no project is masochistic enough to do that). It should fail with an error like the following at runtime so hopefully people will notice:
```Python traceback
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/4lrl4lnlkigfb6jnv3p7qix337yz6zya-python3-3.9.12-env/lib/python3.9/site-packages/gi/importer.py", line 136, in load_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name Lfb, introspection typelib not found
```
But it might be the case that no Python or JavaScript program actually wants to use this library so it might still be useful to have it without introspection.

Fixing it properly is hard, see #72868.
