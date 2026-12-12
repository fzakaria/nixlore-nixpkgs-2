From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: store pinned metadata.json as plain text
Date: Sat, 12 Dec 2026 19:24:48 +0000
Message-ID: <599905.rc4900172075@nixpkgs.nixlore.dev>
In-Reply-To: <599905.patch.e0c6c2d98282@nixpkgs.nixlore.dev>
References: <599905@nixpkgs.nixlore.dev> <599905.patch.e0c6c2d98282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599905#discussion_r4900172075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -331,28 +330,24 @@ def serialize_extensions(processed_extensions: list[dict[str, Any]]) -> None:
> [...]
> -
> -            out.write(serialized_extension)
> +            out.write(serialize_extension(extension))
>              out.write("\n")
>          out.write("]\n")
>  
>  
> +def serialize_extension(extension: dict[str, Any]) -> str:

Could you please split the helper function extraction into a separate commit so it is easier to see the changes?
