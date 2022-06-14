From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Tue, 14 Jun 2022 19:03:42 +0000
Message-ID: <177672.rc897225412@nixpkgs.nixlore.dev>
In-Reply-To: <177672.patch.82da0794c28c@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.patch.82da0794c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897225412
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -84,6 +84,15 @@ sub debug {
> [...]
>  
> +# nixpkgs.system
> +my ($status, @systemLines) = runCommand("nix-instantiate --impure --eval --expr builtins.currentSystem");
> +if ($status != 0 || join("", @systemLines) =~ /error/) {
> +    die "Failed to retrieve current system type from nix.\n";
> +}
> +my $system = substr(@systemLines[0], 0, -1);
> +push @attrs, "nixpkgs.system = lib.mkDefault $system;";

I think it's more correct to set `localSystem`?
