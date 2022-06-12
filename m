From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sun, 12 Jun 2022 13:38:05 +0000
Message-ID: <177273.rc895176114@nixpkgs.nixlore.dev>
In-Reply-To: <177273.patch.3251123a7796@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev> <177273.patch.3251123a7796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#discussion_r895176114
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -39,11 +39,18 @@ rec {
> [...]
> +  # When the input qualifies as absolute file system path, this algorithm is extended slightly: the path to the root directory "/" is encoded as single dash "-". In addition, any leading, trailing or duplicate "/" characters are removed from the string before transformation. Example: /foo//bar/baz/ becomes "foo-bar-baz".
> +  escapeSystemdPath = let
> +    replacePrefix = p: r: s: (if (hasPrefix p s) then r + (removePrefix p s) else s);
> +    trim = s: removeSuffix "/" (removePrefix "/" s);
> +  in s:
> +    replaceChars ["/"] ["-"]
> +    (strings.escapeC (stringToCharacters " !\"#$%&'()*+,;<=>=@[\\]^`{|}~")
> +    (replacePrefix "." (strings.escapeC ["."] ".")

This would escape `.` to `\\x2e` which would then be escaped again
