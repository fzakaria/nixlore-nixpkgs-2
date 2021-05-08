From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:36:39 +0000
Message-ID: <122197.rc628758318@nixpkgs.nixlore.dev>
In-Reply-To: <122197.rc628757515@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev> <122197.rc628757515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#discussion_r628758318
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -83,8 +83,10 @@ rec {
>      { testScript
>      , enableOCR ? false
>      , name ? "unnamed"
> -      # Skip linting (mainly intended for faster dev cycles)
> +      # Skip linting (not advisable)
>      , skipLint ? false
> +      # Skip formatting check
> +    , skipFormatter ? false

You're 100% right about this, but the apparent lack of agreement on this topic still makes me hesitant to decide for everyone. I'd be happy to change it to `true` though.
