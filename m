From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Sat, 20 Jun 2020 13:11:06 +0000
Message-ID: <90884.rc443129799@nixpkgs.nixlore.dev>
In-Reply-To: <90884.patch.75e1819394e7@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.patch.75e1819394e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r443129799
X-GitHub-Login: mmilata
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

Seems unreliable - can you wait for open port? And perhaps try doing some kind of "ping"/"getinfo" request in addition to checking logs?
