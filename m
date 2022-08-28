From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sun, 28 Aug 2022 15:30:58 +0000
Message-ID: <187147.rc956745709@nixpkgs.nixlore.dev>
In-Reply-To: <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r956745709
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/languagetool.nix b/nixos/tests/languagetool.nix
> @@ -0,0 +1,25 @@
> [...]
> +      services.languagetool.enable = true;
> +      services.languagetool.port = port;
> +    };
> +
> +  testScript = ''
> +    def is_up(_) -> bool:
> +        status, _ = machine.execute('curl -d "language=en-US" -d "text=a simple test" http://localhost:${toString port}/v2/check')
> +        return status == 0

why not `wait_until_succeeds` where this is used?
