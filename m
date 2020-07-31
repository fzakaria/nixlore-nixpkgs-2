From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add assertion on distributedBuilds & buildMachines != []
Date: Fri, 31 Jul 2020 02:32:23 +0000
Message-ID: <92415.rc463373994@nixpkgs.nixlore.dev>
In-Reply-To: <92415.patch.250885d0caed@nixpkgs.nixlore.dev>
References: <92415@nixpkgs.nixlore.dev> <92415.patch.250885d0caed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92415#discussion_r463373994
X-GitHub-Login: tadeokondrak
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

Since this uses `&&`, it requires both sides to be true for the assertion to succeed, and `config.nix.buildMachines` is `[]` if you haven't set up distributed builds.
