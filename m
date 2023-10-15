From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 09:54:36 +0000
Message-ID: <243476.rc1359845200@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359753185@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359753185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359845200
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Let all services do their startups, wait for potential post-launch crashes & crash-restart cycles to be done
> +    # Not sure if there's a better way of awaiting this
> +    machine.sleep(10)
> +
> +    # Now check if all indicator services were brought up successfully
> +  '' + lib.strings.concatMapStringsSep "\n" (service: ''
> +    machine.wait_for_unit("${service}", "${user}")
> +  '') nodes.machine.systemd.user.targets."ayatana-indicators".wants;

These indicators exist purely on a service level, there are no inherent graphical components or notifications to them. Individual DEs need to interact with them and handle the drawing. So any testing beyond service checking would be DE-specific.

  Example of how Lomiri handles this
---

In the Lomiri Shell this is handled via [QMenuModel](https://github.com/AyatanaIndicators/qmenumodel). They're drawn in the top-right corner, in an order that is consistent launch-to-launch, but depending on which indicators have been launched. They expand into a detailed view whose contents *could* be OCR'd by clicking on the right-most one and flipping through them with arrow keys, but that seems *not great* to me.
![image](https://github.com/NixOS/nixpkgs/assets/23431373/5395dcd4-2d5d-44ae-8b8a-13596c544490)
![image](https://github.com/NixOS/nixpkgs/assets/23431373/b9ee2457-d08d-4835-9497-7399fbb7556a)
But Lomiri isn't in yet, so this way of testing can't be used anyway.

---

As noted in the OP, I haven't managed to get any indicators to display in MATE (the DE used in the test) yet. But in theory it *should* work. I guess getting that to work *would* be a good non-Lomiri test for the whole system though…
