From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airsonic: force use of jre8
Date: Mon, 03 May 2021 19:19:42 +0000
Message-ID: <121558.rc625309572@nixpkgs.nixlore.dev>
In-Reply-To: <121558.patch.1ce3067c425d@nixpkgs.nixlore.dev>
References: <121558@nixpkgs.nixlore.dev> <121558.patch.1ce3067c425d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121558#discussion_r625309572
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/airsonic.nix b/nixos/tests/airsonic.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    with machine.nested("Waiting for UI to work"):
> +        retry(airsonic_is_up)
> +  '';
> +
> +  # Airsonic is a Java application, and unfortunately requires a significant
> +  # amount of memory.
> +  virtualisation.memorySize = 1024;

This, somewhat counter-intuitively, needs to be in the machine description.

You probably also want to set services.airsonic.maxMemory = 800;

Then the test passes for me in about a minute and a half without too much GC thrashing.
