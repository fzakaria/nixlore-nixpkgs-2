From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Thu, 14 Jan 2021 07:02:11 +0000
Message-ID: <106550.rc557080347@nixpkgs.nixlore.dev>
In-Reply-To: <106550.patch.a2807e67f06f@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.patch.a2807e67f06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r557080347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -42,9 +43,20 @@ mkDerivation rec {
> [...]
> +  escaped_pyqt5_dir = builtins.replaceStrings ["/"] ["\\/"] (toString python3Packages.pyqt5);
> +  platform_tag =
> +    if stdenv.hostPlatform.isDarwin then
> +      "\\\"WS_MACX\\\""
> +    else if stdenv.hostPlatform.isWindows then
> +      "\\\"WS_WIN\\\""
> +    else
> +      "\\\"WS_X11\\\"";

```suggestion
     ''"WS_MACX"''
    else if stdenv.hostPlatform.isWindows then
      ''"WS_WIN"''
    else
      ''"WS_X11"'';
```

or do we need the \"?
