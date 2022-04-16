From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Sat, 16 Apr 2022 16:19:51 +0000
Message-ID: <168327.rc851646668@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc851621481@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc851621481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r851646668
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -126,6 +126,20 @@ rec {
> [...]
> +
> +     Type: repeat :: string -> int -> string
> +
> +     Example:
> +       repeat "A" 3
> +       => "AAA"
> +  */
> +  repeat =

Could always inline this, but it sounds like something that's both simple, slightly non-trivial and generally useful. Maybe I can split this off into a separate commit or even PR instead?
