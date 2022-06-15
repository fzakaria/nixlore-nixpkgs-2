From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 15:03:41 +0000
Message-ID: <177672.rc898098807@nixpkgs.nixlore.dev>
In-Reply-To: <177672.rc897225412@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.rc897225412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r898098807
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

> I appreciate that you try to reduce scope creep, but in this case doing half the work results in the generation of half-assed config state that resides on user machines. hardware-configuration.nix should either be a legacy one without any nixpkgs.* options, or one with nixpkgs.hostPlatform. Supporting a third variation would be painful.

I was mostly trying to unblock you, without asking you to do a bunch of extra work :)

> The existing options are too complicated and less meaningful than the general / Nixpkgs terminology. We ought to fix that.

I agree, excited about the changes you made!
