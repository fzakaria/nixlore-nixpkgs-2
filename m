From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Sun, 30 Jan 2022 19:30:53 +0000
Message-ID: <147011.rc795237872@nixpkgs.nixlore.dev>
In-Reply-To: <147011.rc794990214@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev> <147011.rc794990214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#discussion_r795237872
X-GitHub-Login: lilyinstarlight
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

I'm indifferent to whether this gets added or not, since it is pretty basic and doesn't really prove much. I wanted to add more to this test, but didn't have the time or knowledge to. I mostly added it to begin with to make sure I wasn't breaking anything major while working on the plugin support
