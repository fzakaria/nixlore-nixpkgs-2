From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: Test onboarding flow
Date: Sun, 19 Feb 2023 04:23:51 +0000
Message-ID: <217057.rc1111147342@nixpkgs.nixlore.dev>
In-Reply-To: <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
References: <217057@nixpkgs.nixlore.dev> <217057.patch.9aeeb5b8efb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217057#discussion_r1111147342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant/webdriver.py b/nixos/tests/home-assistant/webdriver.py
> @@ -0,0 +1,252 @@
> [...]
> +    map_marker = select(
> +        S(By.CSS_SELECTOR, "ha-locations-editor", shadow_root=True),
> +        S(By.CSS_SELECTOR, "ha-map", shadow_root=True),
> +        S(By.CSS_SELECTOR, "div.leaflet-marker-pane img"),
> +        origin=onboarding_core_config
> +    )
> +    log.info("Found leaflet-marker-pane", tag=map_marker)
> +    ActionChains(driver).click().click_and_hold().move_by_offset(100, 100).release().perform()

This has sadly no effect, the map marker stays at its position.
