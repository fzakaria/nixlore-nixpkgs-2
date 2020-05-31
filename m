From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 20.0.2 -> 20.0.7
Date: Sun, 31 May 2020 06:35:00 +0000
Message-ID: <89105.rc432915063@nixpkgs.nixlore.dev>
In-Reply-To: <89105.rc431784853@nixpkgs.nixlore.dev>
References: <89105@nixpkgs.nixlore.dev> <89105.rc431784853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89105#discussion_r432915063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -27,7 +27,9 @@
>  with stdenv.lib;
>  
>  let
> -  version = "20.0.2";
> +  # Release calendar: https://www.mesa3d.org/release-calendar.html
> +  # Release frequency: https://www.mesa3d.org/releasing.html#schedule
> +  version = "20.0.7"; # Update only to the final (last planned) release (i.e. X.Y.MAX)?

For the non-feature bumps I expect we could go without manual testing (into staging), in which case the update is quite easy to do.  I also had some ideas about reducing the rebuild amounts significantly, at the very least on non-feature bumps (I could try to recover the ideas).  But perhaps there's no real demand for frequent updates anyway?
