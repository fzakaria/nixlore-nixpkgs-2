From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 12 May 2023 13:42:30 +0000
Message-ID: <228387.rc1192396563@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1192396563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/doas-sudo-shim.nix b/nixos/tests/doas-sudo-shim.nix
> @@ -0,0 +1,33 @@
> [...]
> +    testScript =
> +      ''
> +        with subtest("doas-sudo-shim should work without any options"):
> +            machine.succeed("[ $(su test0 -c 'sudo whoami') = 'root' ]")
> +
> +        with subtest("doas-sudo-shim should work with user option"):
> +            machine.succeed("[ $(su test0 -c 'sudo -u test1 whoami') = 'test1' ]")
> +      '';

```suggestion
    testScript = ''
      with subtest("doas-sudo-shim should work without any options"):
          machine.succeed("[ $(su test0 -c 'sudo whoami') = 'root' ]")

      with subtest("doas-sudo-shim should work with user option"):
          machine.succeed("[ $(su test0 -c 'sudo -u test1 whoami') = 'test1' ]")
    '';
```
