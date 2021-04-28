From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 17:20:26 +0000
Message-ID: <120526.c828634208@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-828634208
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another change I had on that branch. Might as well add it here, it's minor.

Home-assistant supports signaling its supervisor, that it wants to restart, it sends exit code 100 for that. I added support for that using `RestartForceExitStatus=100` and made the termination using that exit code a success using `SuccessExitStatus=100`. This gives us a clean restart of the python interpreter.

Calling the `homeassistant.restart` service from within home-assistant will now restart the systemd unit.

```
hass[17946]: 2021-04-28 19:16:31 INFO (MainThread) [aioesphomeapi.connection] 192.168.120.4: Error while reading incoming messages: Error while receiving data: 0 bytes read on a total of 1 expected bytes
Apr 28 19:16:32 dione systemd[1]: home-assistant.service: Succeeded.
systemd[1]: home-assistant.service: Consumed 16.987s CPU time, received 266.4K IP traffic, sent 532.0K IP traffic.
systemd[1]: home-assistant.service: Scheduled restart job, restart counter is at 1.
dione systemd[1]: Stopped Home Assistant.
systemd[1]: home-assistant.service: Consumed 16.987s CPU time, received 266.4K IP traffic, sent 532.0K IP traffic.
systemd[1]: Starting Home Assistant...
systemd[1]: Started Home Assistant.
hass[18011]: 2021-04-28 19:16:36 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
