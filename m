From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: improve docs, add module tests
Date: Tue, 16 Nov 2021 15:06:06 +0000
Message-ID: <146123.rc750366951@nixpkgs.nixlore.dev>
In-Reply-To: <146123.patch.63b4b8616b69@nixpkgs.nixlore.dev>
References: <146123@nixpkgs.nixlore.dev> <146123.patch.63b4b8616b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146123#discussion_r750366951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libinput.nix b/nixos/tests/libinput.nix
> @@ -0,0 +1,36 @@
> [...]
> +          accelSpeed = "-0.5";
> +        };
> +      };
> +    };
> +
> +  testScript = ''
> +    def expect_xserver_option(option, value):
> +        machine.succeed(f"""cat /var/log/X.0.log | grep -F 'Option "{option}" "{value}"'""")

Can we cat the X.0.log when this fails? Maybe that helps us find the root cause of the test failure.
