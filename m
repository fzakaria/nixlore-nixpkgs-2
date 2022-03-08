From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maigret: 0.4.1 -> 0.4.2
Date: Tue, 08 Mar 2022 13:09:16 +0000
Message-ID: <163315.c1061759194@nixpkgs.nixlore.dev>
In-Reply-To: <163315@nixpkgs.nixlore.dev>
References: <163315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163315#issuecomment-1061759194
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Independent of the version bump this needs some patching/wrapping. At the end of the run the program attempts to write into the nix store:
https://github.com/soxoj/maigret/blob/7decbce08da7fb821ecc7cda00ac6a64b1b7d5a9/maigret/resources/settings.json#L19
This default should be changed to something in the users home and a wrapper should initialize the file in the users home from the one in the nix store.
