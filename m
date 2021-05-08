From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:36:37 +0000
Message-ID: <122197.rc628758316@nixpkgs.nixlore.dev>
In-Reply-To: <122197.patch.8aede709ef72@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev> <122197.patch.8aede709ef72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#discussion_r628758316
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -158,7 +160,7 @@ rec {
>              mkdir -p $out/bin
>  
>              echo -n "$testScript" > $out/test-script

Hm, what about doing something like this instead:

```suggestion
            echo "# fmt: off" > $out/test-script
            echo -n "$testScript" >> $out/test-script
```

I do this by default on all my tests and if I'm not missing something, this causes black to not apply formatting but still does things such as syntax checks and other rather useful things.
