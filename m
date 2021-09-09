From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Drop the environment
Date: Thu, 09 Sep 2021 07:53:13 +0000
Message-ID: <137121.rc705079814@nixpkgs.nixlore.dev>
In-Reply-To: <137121.rc704988114@nixpkgs.nixlore.dev>
References: <137121@nixpkgs.nixlore.dev> <137121.rc704988114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137121#discussion_r705079814
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -20,6 +20,10 @@
>  
>  my $action = shift @ARGV;
>  
> +# Prepare the environment
> +foreach (keys %ENV) {
> +    delete $ENV{$_};
> +}

That won't work because we both forgot about the `NIXOS_NO_SYNC` variable which needs to be retained
