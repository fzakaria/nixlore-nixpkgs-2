From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: Test onboarding flow
Date: Sun, 19 Feb 2023 04:19:00 +0000
Message-ID: <217057.rc1111146879@nixpkgs.nixlore.dev>
In-Reply-To: <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
References: <217057@nixpkgs.nixlore.dev> <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217057#discussion_r1111146879
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant/default.nix b/nixos/tests/home-assistant/default.nix
> @@ -192,5 +216,11 @@ in {
>      with subtest("Check systemd unit hardening"):
>          hass.log(hass.succeed("systemctl cat home-assistant.service"))
>          hass.log(hass.succeed("systemd-analyze security home-assistant.service"))
> +
> +    with subtest("Test onboarding"):
> +        hass.execute(
> +            "systemd-run --wait --unit hass-onboarding -E PATH=${pkgs.geckodriver}/bin:$PATH -E PYTHONUNBUFFERED=1 test-runner"

Putting geckodriver in the PATH is old as well. Only chrome/chromdriver can deal with shadow doms at this time.
