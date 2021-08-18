From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge-1_x: Remove older version of Deluge
Date: Wed, 18 Aug 2021 12:41:55 +0000
Message-ID: <134448.rc691198555@nixpkgs.nixlore.dev>
In-Reply-To: <134448.rc690438335@nixpkgs.nixlore.dev>
References: <134448@nixpkgs.nixlore.dev> <134448.rc690438335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134448#discussion_r691198555
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -180,12 +180,13 @@ in {
> [...]
> -      if versionAtLeast config.system.stateVersion "20.09" then
> -        pkgs.deluge-2_x
> -      else
> -        pkgs.deluge-1_x
> -    );
> +    assertions = [
> +      { assertion = versionAtLeast config.system.stateVersion "20.09";
> +        message = "stateVersion of 20.09 or greater required for deluge-2_x";

Thanks.  I see your point about this message being confusing.  I'm not sure the suggested change works though.  The other part of this change makes it so that `deluge-2_x` is the _only_ Deluge available for use.  The trouble (I guess?) is that before 20.09 the NixOS Deluge service ran `deluge-1_x` and 1.x and 2.x aren't compatible on-disk?

Actually, I have no idea.  But I do know that the service used to give you Deluge 1.x if your state version was older than 20.09 and 2.x if your state version was newer.  I think the consequence of my change is that you *cannot run the NixOS Deluge service* anymore if your state version is older than 20.09.

That sounds pretty bad for users on old systems but I'm not about to set up (or write) a tool to upgrade Deluge state from 1.x to 2.x either.

Maybe I can try to capture more of those ideas in this message, at least.
