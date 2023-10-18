From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dspdfviewer: init at 1.15.1
Date: Wed, 18 Oct 2023 21:38:11 +0000
Message-ID: <221152.rc1364568518@nixpkgs.nixlore.dev>
In-Reply-To: <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
References: <221152@nixpkgs.nixlore.dev> <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221152#discussion_r1364568518
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/dspdfviewer/default.nix b/pkgs/applications/office/dspdfviewer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = " Dual-Screen PDF Viewer for latex-beamer";
> +    homepage = "https://dspdfviewer.danny-edel.de/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ e1mo ];
> +    changelog = "https://github.com/dannyedel/dspdfviewer/blob/v${version}/CHANGELOG.md";
> +    platforms = [ "x86_64-linux" "aarch64-linux" ]; # Offborg builds fail on aarch64-darwin, x86_64-darwin. I'm unable to test/debug this

I'd do this:

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin; # Ofborg builds fail on darwin. Don't have the resources to test/debug this.
```
