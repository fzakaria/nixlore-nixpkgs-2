From: "moritzrickert" <moritzrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add invite only registrations
Date: Sat, 14 Oct 2023 08:52:49 +0000
Message-ID: <260877.rc1359261932@nixpkgs.nixlore.dev>
In-Reply-To: <260877.rc1358339733@nixpkgs.nixlore.dev>
References: <260877@nixpkgs.nixlore.dev> <260877.rc1358339733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260877#discussion_r1359261932
X-GitHub-Login: moritzrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -78,9 +78,9 @@ in {
>      server = {
>        disableRegistration = mkOption {
>          default = true;
> -        type = types.bool;
> +        type = with types; either bool string;

Good point. Didn't think of that. I have now included your suggestion and removed the explicit assertion.
