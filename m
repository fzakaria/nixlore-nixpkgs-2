From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:50:35 +0000
Message-ID: <122197.rc628759688@nixpkgs.nixlore.dev>
In-Reply-To: <122197.rc628758316@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev> <122197.rc628758316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#discussion_r628759688
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -158,7 +160,7 @@ rec {
>              mkdir -p $out/bin
>  
>              echo -n "$testScript" > $out/test-script

Okay, just checked: It basically just does a syntax check. Maybe using something like `pyflakes` is a better idea because it does have useful checks, eg. usage of undefined variables, invalid format arguments, duplicate arguments, shadowed loop vars and more.
