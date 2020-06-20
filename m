From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Sat, 20 Jun 2020 13:30:14 +0000
Message-ID: <90884.rc443131103@nixpkgs.nixlore.dev>
In-Reply-To: <90884.rc443129799@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.rc443129799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r443131103
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wasabibackend.nix b/nixos/tests/wasabibackend.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("wasabibackend.service")
> +    machine.wait_until_succeeds(
> +        "grep 'Wasabi Backend started' /var/lib/wasabibackend/.walletwasabi/backend/Logs.txt"
> +    )
> +    machine.sleep(5)

It is unreliable :( the port is opened right away, as well as the service. There is no way to check for it until the config is initialized. The 5 seconds there is plenty so far, if this is going to fail due to we can always increase it.
