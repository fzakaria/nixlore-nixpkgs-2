From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Fri, 03 Sep 2021 11:23:28 +0000
Message-ID: <136478.rc701813668@nixpkgs.nixlore.dev>
In-Reply-To: <136478.rc701677281@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev> <136478.rc701677281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#discussion_r701813668
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -124,10 +64,41 @@ sub boolIsTrue {
> [...]
>      write_file($fn, { append => 1 }, "$unit\n") if $action ne "dry-activate";
>  }
>  
> +sub pathToUnitName {
> +    my ($curSystemd, $path) = @_;
> +    # Use current version of systemctl binary before daemon is reexeced.
> +    open my $cmd, "-|", "$curSystemd/systemd-escape", "--suffix=mount", "-p", $path
> +        or die "Unable to escape $path!\n";

Applied in https://github.com/Mic92/nixpkgs/commit/e455170f0869021a2a0e0720ac2f29cf22dbaf84 but let's fix this later.
