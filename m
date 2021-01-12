From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Tue, 12 Jan 2021 17:57:00 +0000
Message-ID: <108798.rc555966826@nixpkgs.nixlore.dev>
In-Reply-To: <108798.patch.3b03c18dc8c9@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev> <108798.patch.3b03c18dc8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#discussion_r555966826
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pyrcc5 -o src/rmview/resources.py resources.qrc
> +  '';
> +
> +  preFixup = ''
> +    wrapQtApp "$out/bin/rmview"
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
See #108938
