From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 20 Apr 2022 15:52:44 +0000
Message-ID: <168327.rc854301087@nixpkgs.nixlore.dev>
In-Reply-To: <168327.patch.2a054da32988@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.patch.2a054da32988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r854301087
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

The argument order is wrong, the integer should come first and the string last, otherwise it does not play nice with currying.

```
repeat 4 "A"
```
