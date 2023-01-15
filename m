From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Sun, 15 Jan 2023 12:00:42 +0000
Message-ID: <210824.rc1070573681@nixpkgs.nixlore.dev>
In-Reply-To: <210824.rc1070542956@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev> <210824.rc1070542956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1070573681
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -67,6 +74,7 @@ stdenv.mkDerivation rec {
>    '' else null;
>  
>    configureFlags = [
> +    "--sysconfdir=/etc"

We don't want the sysconfdir to be in `$out`, since that would mean that you still can't manage gtk config declaratively. (which this PR tries to change)
