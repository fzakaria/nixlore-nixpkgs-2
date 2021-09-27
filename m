From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Mon, 27 Sep 2021 11:38:04 +0000
Message-ID: <134618.c927789279@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927789279
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have many networks, which is pretty common, managing tens of `pskFile`s is not very handy.
Also, `psk` is not the only setting where one may use a secret: there's `pskRaw` and `auth` for WPA enterprise networks. The latter is free-form, so there's no way to know where to expand the `pskFile`.

We could add a `pskFile` and `pskRawFile`, but they can't replace `environmentFile` entirely.

EDIT: We could add an `authFile` where the user place the entire `auth` configuration. Still, I think a single environment file is better over a per-network file.
