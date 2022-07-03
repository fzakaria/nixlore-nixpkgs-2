From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sun, 03 Jul 2022 13:34:14 +0000
Message-ID: <177273.rc912488459@nixpkgs.nixlore.dev>
In-Reply-To: <177273.patch.4284ac9dfb11@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev> <177273.patch.4284ac9dfb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#discussion_r912488459
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -305,6 +330,18 @@ rec {
>    */
>    escape = list: replaceChars list (map (c: "\\${c}") list);
>  
> +  /* Escape occurence of the element of `list` in `string` by
> +     converting to it's ASCII value and prefixing it with \\x.

mention that it only works with printable ascii characters. For non printable ones, I wonder if it is correct to map the caracter 7 to `\x7` instead of `\x07`.
