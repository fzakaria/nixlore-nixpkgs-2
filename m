From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 16:14:40 +0000
Message-ID: <253764.rc1330386374@nixpkgs.nixlore.dev>
In-Reply-To: <253764.patch.759ec1113d0a@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.patch.759ec1113d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1330386374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -584,13 +579,11 @@ in {
>          SystemCallFilter = [
>            "@system-service"
>            "~@privileged"
> -        ] ++ optionals (any useComponent componentsUsingPing) [
> -          "capset"

We also need to keep that for `wake_on_lan`.
