From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Mon, 22 Jun 2020 10:40:13 +0000
Message-ID: <91188.c647435753@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-647435753
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming if you feel confident that you write a `settings` option that covers every possibility in `hostapd.conf` then you can simply remove the `extraConfig` option with `mkRemovedOptionModule`. If you aren't confident that your `settings` can cover every edge case (yet) then taking the approach of keeping `extraConfig` around for a release, marking it as deprecated, will allow using to report any configuration they can't produce with `settings` but could with `extraConfig`.

See https://github.com/NixOS/nixpkgs/pull/73872 for a nice example of deprecating. At this point @filalex77 might consider making a simple PR removing the `services.hardware.bluetooth.extraConfig` as their original change was over a release ago and I haven't heard any reported issues over it.

To directly answer your question, though, the above mentioned RFC is currently the main discussion point around introducing `settings` options and will eventually introduce official process/documentation in the NixOS manual.
