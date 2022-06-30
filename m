From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 08:33:33 +0000
Message-ID: <179425.rc910757257@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc909679143@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc909679143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r910757257
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/phylactery.nix b/nixos/tests/web-apps/phylactery.nix
> @@ -0,0 +1,19 @@
> [...]
> +      library = "/tmp";
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("phylactery")
> +    machine.wait_for_open_port(8080)

I added `/` fetching, and HTTP is beyond TCP I suppose, but not much meaningful stuff can really be done here.  I'll add tests to upstream in later releases.
