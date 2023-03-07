From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Tue, 07 Mar 2023 06:28:48 +0000
Message-ID: <218721.rc1127392126@nixpkgs.nixlore.dev>
In-Reply-To: <218721.patch.0ddfb0a5dfc4@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.patch.0ddfb0a5dfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1127392126
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -303,6 +303,41 @@ let
> [...]
> +        (assertValueOneOf "UDP6ZeroChecksumRx" boolValues)
> +      ];
> +
> +      sectionL2TPSession = checkUnitConfig "L2TPSession" [
> +        (assertOnlyFields [
> +          "Name"
> +          "SessionId"
> +          "PeerSessionId"

all three compulsory
