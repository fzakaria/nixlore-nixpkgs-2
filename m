From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 20 Apr 2022 15:53:57 +0000
Message-ID: <168327.rc854302267@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc854301087@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc854301087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r854302267
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -126,6 +126,20 @@ rec {
> [...]
> +       repeat "A" 3
> +       => "AAA"
> +  */
> +  repeat =
> +    # String to repeat
> +    s:
> +    # Number of times to repeat it
> +    n: concatMapStrings (lib.const s) (lib.range 0 (n - 1));

Huh, I don’t know why github showed me an outdated version of this.
