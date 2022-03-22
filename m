From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.greTunnels: Add ttl option
Date: Tue, 22 Mar 2022 17:49:17 +0000
Message-ID: <165285.rc832461503@nixpkgs.nixlore.dev>
In-Reply-To: <165285.rc832422944@nixpkgs.nixlore.dev>
References: <165285@nixpkgs.nixlore.dev> <165285.rc832422944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165285#discussion_r832461503
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -514,12 +514,14 @@ let
>                    local = "192.168.2.1";
>                    remote = "192.168.2.2";
>                    dev = "eth2";
> +                  ttl = 225;

just checked: `ip tunnel` reports the ttl of a tunnel, so we can check its output for the configured value. (optionally `ip -j tunnel` and parsing the json in python to avoid string comparisons for extra niceness)
