From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Thu, 19 Oct 2023 23:24:25 +0000
Message-ID: <243476.rc1366231486@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359753185@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359753185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1366231486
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

MATE *can* show `ayatana-indicator-session` with some patching.

![Bildschirmfoto_2023-10-20_01-54-41](https://github.com/NixOS/nixpkgs/assets/23431373/48edea75-7b02-42ae-b9ad-38eba8fc9886)

But it seems too picky to do any full-blown OCR testing with (neither `messages` nor `power` get rendered), and the test setup would involve configuring the panel to add the indicator applet and navigating the mouse onto wherever `session` ends up. Overall not worth it IMO, but I'll at least look into submitting the patches requires to let MATE display some of these.
