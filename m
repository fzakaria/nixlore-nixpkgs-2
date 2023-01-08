From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 02:24:35 +0000
Message-ID: <208333.rc1064072059@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1064069842@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1064069842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064072059
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      iproute2
> +      jq
> +      wireguard-tools
> +    ];
> +    execer = [
> +      "cannot:${iproute2}/bin/ip"
> +      "cannot:${wireguard-tools}/bin/wg-quick"
> +    ];

It is, (but I did the same in my diff: https://github.com/abathur/nixpkgs/commit/d6030d4be4a6c8fb084f617d9991b5211405596e#diff-30325ce60c431ba4328f918690dc08e9999399684a0747ba4af0e9648c238bc4R52-R55).

I don't have a great guide on these yet (though I did start one at some point; trying to defer this work until someone's asking so that it can be shaped by feedback).

We can discuss this elsewhere (Matrix? resholve's repo?), but the broad strokes are:
1. If binlore isn't handling the language/format these executables are in, we can add/improve its YARA rules
2. binlore uses very loose heuristics to look for any exec behavior, so if it *is* handling the language/format, we need to look at the source to disambiguate.
    - If it isn't actually user-controlled from the CLI, we can set an override in binlore to ~whitelist it.
    - Since these overrides are heavy-handed/fragile (the executable could gain exec in some future version), it would be _extremely_ ideal to lay down some practices for getting the assumptions from hand audits under test. (No expectation here. Just a task that needs doing. I have some WIP somewhere, but I haven't had time to revisit it for a while.)
3. If it *does* have user-controlled exec behavior, resholve needs a parser that can identify invocations that use it. This is some mix of collecting research and writing a parser.
