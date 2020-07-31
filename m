From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add assertion on distributedBuilds & buildMachines != []
Date: Fri, 31 Jul 2020 02:40:18 +0000
Message-ID: <92415.rc463375908@nixpkgs.nixlore.dev>
In-Reply-To: <92415.rc463373994@nixpkgs.nixlore.dev>
References: <92415@nixpkgs.nixlore.dev> <92415.rc463373994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92415#discussion_r463375908
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -439,6 +439,13 @@ in
>  
>    config = {
>  
> +    assertions = [
> +      {
> +        assertion = (!config.nix.distributedBuilds) && config.nix.buildMachines != [];

oops - thanks, i was thinking of it backwards; fixed in 67b6e5639126ab6e8ec5d2b303aa9736a626b609
