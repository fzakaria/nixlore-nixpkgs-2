From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Thu, 06 Oct 2022 14:29:04 +0000
Message-ID: <191861.rc989123324@nixpkgs.nixlore.dev>
In-Reply-To: <191861.rc987490587@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.rc987490587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r989123324
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -325,6 +325,7 @@ let
>          '');
>        } // optionalAttrs (data.listenHTTP != null && toInt (elemAt (splitString ":" data.listenHTTP) 1) < 1024) {
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

> AmbientCapabilities was added because of #191794

I'm talking about the other option, which was added in place of AmbientCapabilities in 65f1b8c6ae2f2cf6a13d77b98b42eba31eef0424

@m1cr0man Shouldn't the test in that PR have caught this earlier? 🤔
