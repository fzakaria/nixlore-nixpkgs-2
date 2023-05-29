From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 29 May 2023 11:24:02 +0000
Message-ID: <222536.c1567004437@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1567004437
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can pick one depending what is the rationale for the system under test, I don't know that much hostapd to decide for a sensible one.

Thanks for the pointers :) I've decided to go with your second suggestion, since this allows isolated testing and it's easier to determine whether the connection is established correctly. Now there are 5 isolated tests:

- basic wpa_supplicant tests (preexisting)
- 4 tests wpa_supplicant connecting to hostapd
  - to a SAE only hotspot using SAE
  - to a SAE-WPA2 mixed hotspot using SAE
  - to a SAE-WPA2 mixed hotspot using WPA2
  - to a WPA2 only hotspot using WPA2
