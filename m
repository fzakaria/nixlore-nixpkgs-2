From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 16:57:58 +0000
Message-ID: <152443.c1002196920@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002196920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To confirm if I understood your contribution correctly allow me to rephrase it:

The culrpit in our module is that our default setting for `authProtocols` enables all these key_mgmt types by default and we should instead make the user set this value explicitly. And that is because wpa_supplicant will, by design, not fallback gracefully.
