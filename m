From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:28:54 +0000
Message-ID: <122197.rc628757515@nixpkgs.nixlore.dev>
In-Reply-To: <122197.patch.8aede709ef72@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev> <122197.patch.8aede709ef72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#discussion_r628757515
X-GitHub-Login: aszlig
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

Having this `false` by default wouldn't prevent those annoyances (you get annoyed, then enable `skipFormatter` until all tests have it enabled?) unless we use `skipFormatter = true;` for every test, which then in turn poses the question why we need black *at all*.
