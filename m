From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Mon, 12 Oct 2020 16:45:46 +0000
Message-ID: <100199.rc503415452@nixpkgs.nixlore.dev>
In-Reply-To: <100199.patch.99d511124620@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.patch.99d511124620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r503415452
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -625,6 +625,10 @@ sub generateNetworkingDhcpConfig {
> 
>          my $networkingDhcpConfig = generateNetworkingDhcpConfig();
> 
> +        my $desktopConfiguration = <<EOF;

```suggestion
        (my $desktopConfiguration = <<EOF)=~s/^/  /gm;
```
This will add two spaces to in front of each line
