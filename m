From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 3.0.1 -> 3.0.3
Date: Tue, 29 Dec 2020 23:32:02 +0000
Message-ID: <107904.rc549886854@nixpkgs.nixlore.dev>
In-Reply-To: <107904.rc549858916@nixpkgs.nixlore.dev>
References: <107904@nixpkgs.nixlore.dev> <107904.rc549858916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107904#discussion_r549886854
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
> @@ -24,7 +24,8 @@ mkDerivation rec {
>        LaTeX editing with completion, structure viewer, preview,
>        spell checking and support of any compilation chain.
>      '';
> -    homepage = "http://texstudio.sourceforge.net";
> +    homepage = "https://texstudio.org";
> +    changelog = "https://github.com/texstudio-org/texstudio/blob/${version}/utilities/manual/CHANGELOG.txt";
>      license = licenses.gpl2Plus;
>      platforms = [ "x86_64-linux" ];

Hm, the derivation got built, but did not contain any binaries in `$out`

Maybe let's just use `platforms.linux` then:

```suggestion
    platforms = platforms.linux;
```
