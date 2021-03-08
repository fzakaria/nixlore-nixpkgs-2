From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Mon, 08 Mar 2021 19:43:16 +0000
Message-ID: <113317.rc589698360@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc586836666@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc586836666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r589698360
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postrunner.nix b/nixos/tests/postrunner.nix
> @@ -0,0 +1,38 @@
> [...]
> +        machine.send_chars("foobar\n")
> +        machine.wait_until_succeeds("pgrep -u alice bash")
> +        machine.screenshot("0_alice_logged_in")
> +
> +    with subtest("Use postrunner"):
> +        machine.succeed("echo ${pkgs.postrunner.meta.version}")
> +        machine.screenshot("1_should_be_postrunner_version")
> +        machine.succeed("postrunner --version")

Sorry, but this is beyond my novice NixOS level.

As I understand, I should

1. Remove the file `nixos/tests/postrunner.nix ` and
2. Add somehow a derivation of bundlerApp where I add some lines like
```ruby
    doInstallCheck = true;
    installCheckPhase = ''
      if [[ "$out/bin/postrunner --version)" == "postrunner version 1.0.4" ]]; then
        echo 'postrunner smoke check passed'
      else
        echo 'postrunner smoke check failed'
        return 1
      fi
    '';
```

But I found no file under nixpks where a bundlerApp has a checkInstall. And I am not versed enough to make this happen.

Can you give me hint or a sketch of the solution?

Thanks in advance.
