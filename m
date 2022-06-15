From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 05:26:49 +0000
Message-ID: <177672.rc897548282@nixpkgs.nixlore.dev>
In-Reply-To: <177672.rc897225412@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.rc897225412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897548282
X-GitHub-Login: Ericson2314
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

Do you mean to change this line after everything else?
