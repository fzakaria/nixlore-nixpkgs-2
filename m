From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttpr-opentracker: init at 1.6.1
Date: Mon, 18 Jan 2021 19:17:14 +0000
Message-ID: <106789.rc559757840@nixpkgs.nixlore.dev>
In-Reply-To: <106789.patch.ec6b4e6af3cc@nixpkgs.nixlore.dev>
References: <106789@nixpkgs.nixlore.dev> <106789.patch.ec6b4e6af3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106789#discussion_r559757840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alttpr-opentracker/default.nix b/pkgs/applications/misc/alttpr-opentracker/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    chmod -R g-w $out
> +
> +    makeWrapper $out/share/OpenTracker/OpenTracker $out/bin/OpenTracker \
> +      --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 1 \
> +      --prefix LD_LIBRARY_PATH : ${ld_path}
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
