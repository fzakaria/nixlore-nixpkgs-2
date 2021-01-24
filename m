From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda.withPackages: use GHC with ieee754 as default
Date: Sun, 24 Jan 2021 13:01:43 +0000
Message-ID: <110501.rc563289403@nixpkgs.nixlore.dev>
In-Reply-To: <110501.rc563289242@nixpkgs.nixlore.dev>
References: <110501@nixpkgs.nixlore.dev> <110501.rc563289242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110501#discussion_r563289403
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/agda.nix b/nixos/tests/agda.nix
> @@ -36,6 +36,8 @@ in
>          "cp ${hello-world} HelloWorld.agda"
>      )
>      machine.succeed("agda -l standard-library -i . -c HelloWorld.agda")
> +    # Check execution
> +    machine.succeed('test "$(./HelloWorld)" = "Hello World!"')

Perhaps, I am not an expert on testing, but if it works and gives a nice error message then that is surely an improvement
