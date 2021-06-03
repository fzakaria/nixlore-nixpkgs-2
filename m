From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 12:22:44 +0000
Message-ID: <125418.rc644745893@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc644510832@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc644510832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r644745893
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,256 @@
> [...]
> +def test_script() -> None:
> +    exec(os.environ["testScript"])
> +
> +
> +class Driver():
> +    def __init__(self, machine_class, log, vm_scripts, keep_vm_state,
> +                 configure_python_repl=id,
> +                 machine_config_modifier=lambda x: x):

How does this "magic" work? I'd never seen that before, but if this spares us declaring lambdas as defaults, then it's great. :+1:
