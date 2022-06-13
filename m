From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Mon, 13 Jun 2022 11:19:39 +0000
Message-ID: <177501.c1153792631@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1153792631
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora I assume you've not changed your NetworkManager backend and are using `wpa_supplicant`. As of version 2.10 of `wpa_supplicant`, WEP support is not enabled by default (see https://github.com/NixOS/nixpkgs/pull/155266). Newer versions of NetworkManager have a better error about not supporting WEP (starting with 1.38), which is present in 22.05.

You could work around this problem by overriding `wpa_supplicant` locally to build with `CONFIG_WEP=y`.
