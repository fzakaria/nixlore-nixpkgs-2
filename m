From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Thu, 21 Nov 2024 02:21:37 +0000
Message-ID: <180872.c2489930750@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2489930750
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered another issue using this new approach: when using `psk=ext:password` with `sae_password_id`, it failed to connect to the AP. But it works fine if I use `sae_password` with a string (without the external file).

This seems to be an upstream issue, but I just want to mention it here as the previous `environmentFile` approach works in such scenario (and it is a more general approach that is widely used in other modules too)
