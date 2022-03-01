From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Tue, 01 Mar 2022 22:23:50 +0000
Message-ID: <161596.c1055918985@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1055918985
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through your initial review and added an initial settings option as well as linking of the resulting configuration file.

The tests are still failing for multiple reasons:

- Mimic is missing, but configured as the default
  https://github.com/MycroftAI/mycroft-core/blob/322a4c55993605bff1fbf88a3cfbb109dc144c74/mycroft/configuration/mycroft.conf#L310
  ```
  mycroft-audio[591]: Exception: Mimic was not found. Run install-mimic.sh to install it.
  ```
- Tries to verify internet connectivity
  ```
  mycroft-skills[596]: 2022-03-01 22:10:56.079 | ERROR    |   596 | mycroft.util.network_utils:_connected_dns:69 | Unable to connect to primary DNS server, trying secondary...
  mycroft-skills[596]: 2022-03-01 22:10:56.237 | ERROR    |   596 | mycroft.util.network_utils:_connected_ncsi:46 | Unable to verify connection via NCSI endpoint.
  ````
- Tries to download precise. That's the part with the model download we need to patch
  https://github.com/MycroftAI/mycroft-core/blob/322a4c55993605bff1fbf88a3cfbb109dc144c74/mycroft/configuration/mycroft.conf#L209-L214
  ```
  mycroft-speech-client[598]: 2022-03-01 22:10:59.622 | ERROR    |   598 | mycroft.client.speech.hotword_factory:update_precise:269 | Precise could not be downloaded(ConnectionError(MaxRetryError("HTTPSConnectionPool(host='github.com', port=443): Max retries exceeded with url: /MycroftAI/precise-data/raw/dist/x86_64/latest (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7f58882e62b0>: Failed to establish a new connection: [Errno -2] Name or service not known'))")))
  ```
  https://github.com/MycroftAI/precise-data/tree/dist
- Can't find an audio output in the VM
  ```
  mycroft-speech-client[598]: OSError: [Errno -9996] Invalid input device (no default output device)
  ```
