From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sun, 03 Jul 2022 13:49:04 +0000
Message-ID: <177273.rc912490317@nixpkgs.nixlore.dev>
In-Reply-To: <177273.patch.3251123a7796@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev> <177273.patch.3251123a7796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#discussion_r912490317
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -39,11 +39,18 @@ rec {
> [...]
> +  escapeSystemdPath = let
> +    replacePrefix = p: r: s: (if (hasPrefix p s) then r + (removePrefix p s) else s);
> +    trim = s: removeSuffix "/" (removePrefix "/" s);
> +  in s:
> +    replaceChars ["/"] ["-"]
> +    (replacePrefix "." (strings.escapeC ["."] ".")
> +    (strings.escapeC (stringToCharacters " !\"#$%&'()*+,;<=>=@[\\]^`{|}~")
> +    (if s == "/" then s else trim (strings.normalizePath s))));

this fails for `s = "///"`
