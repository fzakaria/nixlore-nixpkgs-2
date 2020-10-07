From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 18:08:55 +0000
Message-ID: <93450.rc501211438@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500956673@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500956673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r501211438
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,83 +257,129 @@ in {
>  
>        dataDir = mkOption {
>          type = types.path;
> -        default = "/var/lib/mediatomb";
> +        default = "/var/lib/${name}";
>          description = ''
> -          The directory where mediatomb stores its state, data, etc.
> +          The directory where ${name} stores its state, data, etc.

I won't rename name because i don't want to change too much the existing part.
I settled on using`{serverName}` in the description, does that sound good enough?
