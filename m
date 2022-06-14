From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Tue, 14 Jun 2022 19:45:52 +0000
Message-ID: <177672.rc897257325@nixpkgs.nixlore.dev>
In-Reply-To: <177672.rc897225412@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.rc897225412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897257325
X-GitHub-Login: roberth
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

Hm, you have a point, but `localSystem` isn't correct either, when `crossSystem` is set.
So the thing is, we can't really specify the host system with a single option.

What we want to set is the "host" system.

|Variable |Meaning when straight  | Meaning when cross|
--- | --- | ---|
|system|host|build|
|localSystem|host|build|
|crossSystem|null|host|

So there's no variable for `host`.

Damn, for a minute I thought this change was going to be simple.
