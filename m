From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Mon, 13 Dec 2021 23:09:41 +0000
Message-ID: <141398.rc768192792@nixpkgs.nixlore.dev>
In-Reply-To: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.patch.acf339685748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r768192792
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -70,6 +79,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
>      machine.wait_for_unit("default.target", "alice")
>  
> +    # Regression test for https://github.com/NixOS/nixpkgs/issues/105049
> +    with subtest("systemd reads timezone database in /etc/zoneinfo"):
> +        list_timers = machine.succeed("systemctl list-timers | cat")
> +        assert re.search(
> +            "^Wed ....-..-.. 01:00:00 UTC.*oncalendar-test.timer\s+oncalendar-test.service$",
> +            list_timers, re.M)

```suggestion
        timer = machine.succeed("TZ=UTC systemctl show --property=TimersCalendar oncalendar-test.timer")
        assert re.search("next_elapse=Wed ....-..-.. 01:00:00 UTC", timer)
```

This seems slightly less fragile.
