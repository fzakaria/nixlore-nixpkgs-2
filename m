From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Load optional deps from PYTHONPATH
Date: Mon, 20 Feb 2023 17:45:54 +0000
Message-ID: <217089.rc1112215601@nixpkgs.nixlore.dev>
In-Reply-To: <217089.rc1112188249@nixpkgs.nixlore.dev>
References: <217089@nixpkgs.nixlore.dev> <217089.rc1112188249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217089#discussion_r1112215601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -169,25 +175,28 @@ in {
> [...]
> +        journal = get_journal_since(cursor)
> +        for domain in ["esphome"]:
> +            assert f"Setup of domain {domain} took" in journal, f"{domain} setup missing"
>  
>      with subtest("Check that no errors were logged"):
> -        output_log = hass.succeed("cat ${configDir}/home-assistant.log")
> -        assert "ERROR" not in output_log
> +        output_log = hass.fail("grep -q ERROR '${configDir}/home-assistant.log'")

Great, applied that in the latest version.
