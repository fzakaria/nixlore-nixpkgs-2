From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Mon, 27 Sep 2021 10:41:24 +0000
Message-ID: <134618.c927742558@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927742558
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a cleaner alternative to exposing the `EnvironmentFile` to the user would be to add a `networking.wireless.networks.<name>.pskFile` option. If `pskFile` is set, write something like `psk=@psk_${ssid}@` to the config, and substitute that with the contents of the `pskFile` in the startup script.
