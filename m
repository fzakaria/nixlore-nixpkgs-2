From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: test failure
Date: Thu, 11 Jun 2020 17:45:11 +0000
Message-ID: <90149.c642833829@nixpkgs.nixlore.dev>
In-Reply-To: <90149@nixpkgs.nixlore.dev>
References: <90149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90149#issuecomment-642833829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding

    with subtest("Complete Home Assistant onboarding"):
        hass.succeed(
            "curl http://localhost:8123/api/onboarding/users --data-binary "
            """'{"client_id":"http://localhost:8123/","name":"user","username":"user","password":"pass","language":"en"}'"""
        )
        hass.succeed("curl http://localhost:8123/api/onboarding/core_config")
        hass.succeed("curl http://localhost:8123/api/onboarding/integration")

and configuring a `trusted_networks` auth provider without success.
