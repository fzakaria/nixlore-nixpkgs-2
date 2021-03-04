From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 19:24:18 +0000
Message-ID: <115016.rc587754438@nixpkgs.nixlore.dev>
In-Reply-To: <115016.rc586826352@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.rc586826352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r587754438
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -860,7 +868,7 @@
>      "tradfri" = ps: with ps; [ ]; # missing inputs: pytradfri[async]
>      "trafikverket_train" = ps: with ps; [ pytrafikverket ];
>      "trafikverket_weatherstation" = ps: with ps; [ pytrafikverket ];
> -    "transmission" = ps: with ps; [ transmissionrpc ];
> +    "transmission" = ps: with ps; [ ]; # missing inputs: transmissionrpc

It needs an entry in `PKG_PREFERENCES` of `parse-requirements.py`.

I guess that Martin will run `parse-requirements.py` before finishing this PR anyways and with the new entry in the dict we will end-up a `component-packages.nix` that contains `transmissionrpc` again.
