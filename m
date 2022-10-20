From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Thu, 20 Oct 2022 18:13:58 +0000
Message-ID: <177273.rc1000970729@nixpkgs.nixlore.dev>
In-Reply-To: <177273.rc912488459@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev> <177273.rc912488459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#discussion_r1000970729
X-GitHub-Login: D4ndellion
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

I've now documented that it only works for printable characters, You're quite right about the non-printable ones as well, but I think we would need a nix builtin to deal with those anyways
