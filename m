From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Fri, 10 Mar 2023 23:47:08 +0000
Message-ID: <218721.rc1132974783@nixpkgs.nixlore.dev>
In-Reply-To: <218721.rc1127391840@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.rc1127391840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1132974783
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -303,6 +303,41 @@ let
>  
>        sectionTap = checkUnitConfig "Tap" tunChecks;
>  
> +      sectionL2TP = checkUnitConfig "L2TP" [
> +        (assertOnlyFields [
> +          "TunnelId"
> +          "PeerTunnelId"
> +          "Remote"

I just noticed that `assertHasField` here also does not work. This is a bit unfortunate, since this section is a bit more complicated, but I guess this will also have to do without check.
