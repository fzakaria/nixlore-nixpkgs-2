From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 02:20:11 +0000
Message-ID: <120526.rc621759497@nixpkgs.nixlore.dev>
In-Reply-To: <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev> <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#discussion_r621759497
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -245,22 +245,71 @@ in {
> [...]
> +          # https://www.home-assistant.io/integrations/emulated_hue
> +          "CAP_NET_BIND_SERVICE"
> +        ] ++ lib.optionals (useComponent "nmap_tracker") [
> +          # https://www.home-assistant.io/integrations/nmap_tracker#linux-capabilities
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_BIND_SERVICE"
> +          "CAP_NET_RAW"
> +        ]));

FWIW: I came up with this list by grepping the home-assistant website.

We've somewhat covered the bluetooth and nmap trackers as well as emulated_hue.

I'm not quite sure how we can handle the capabilities on `hcitool` or `nmap`, can anyone give these a shot? Or is it enough if they are called from within this systemd units context?

We don't have support for `ps4`, `eddystone_temperature` and `kulersky`
```bash
❯ rg "\\bcap_"
source/_integrations/bluetooth_le_tracker.markdown
80:sudo setcap 'cap_net_raw,cap_net_admin+eip' $(readlink -f $(which python3))
81:sudo setcap 'cap_net_raw+ep' $(readlink -f $(which hcitool))

source/_integrations/dwd_weather_warnings.markdown
36:A list of valid warncell ids and names can be found at https://www.dwd.de/DE/leistungen/opendata/help/warnungen/cap_warncellids_csv.html.

source/_integrations/emulated_hue.markdown
170:sudo setcap 'cap_net_bind_service=+ep' /srv/homeassistant/homeassistant_venv/bin/python3

source/_integrations/eddystone_temperature.markdown
28:sudo setcap 'cap_net_raw,cap_net_admin+eip' $(readlink -f $(which python3))

source/_integrations/nmap_tracker.markdown
95:sudo setcap cap_net_raw,cap_net_admin,cap_net_bind_service+eip /usr/bin/nmap

source/_integrations/kulersky.markdown
38:sudo setcap 'cap_net_raw,cap_net_admin+eip' `readlink -f \`which python3\``
39:sudo setcap 'cap_net_raw+ep' `readlink -f \`which hcitool\``

source/_integrations/ps4.markdown
67:sudo setcap 'cap_net_bind_service=+ep' <python>
75:sudo setcap 'cap_net_bind_service=+ep' /usr/bin/python3.5
```
