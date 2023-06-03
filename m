From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 03 Jun 2023 16:11:30 +0000
Message-ID: <230380.rc1215629848@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1215629848
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zwave-js.nix b/nixos/tests/zwave-js.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("zwave-js.service")
> +    machine.wait_for_open_port(3000)

Any success message in the journal we could wait for? This could exit early and we'd never know.
