From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Sat, 29 Jan 2022 03:09:44 +0000
Message-ID: <147011.rc794990214@nixpkgs.nixlore.dev>
In-Reply-To: <147011@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#discussion_r794990214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/supercollider.nix b/nixos/tests/supercollider.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  testScript = ''
> +    machine.execute('jackd -rd dummy &>/dev/null &')
> +    machine.succeed('jack_wait -w -t 60')
> +    machine.execute('scsynth -t 9999 &>/dev/null &')
> +    machine.wait_for_open_port(9999)
> +  '';
> +})

I am not sure if this is worth a vm tests because they are quite expensive.
