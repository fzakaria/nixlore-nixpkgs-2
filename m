From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Fri, 03 Sep 2021 07:49:24 +0000
Message-ID: <136478.rc701677281@nixpkgs.nixlore.dev>
In-Reply-To: <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev> <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#discussion_r701677281
X-GitHub-Login: stigtsp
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

```suggestion
    open(my $cmd, "-|", "$curSystemd/systemd-escape", "--suffix=mount", "-p", $path)
        or die "Unable to escape $path! $!\n";
```

I'd consider parentheses here to avoid pitfalls with precedence with `or` and `||`, also nice to include any error message set in `$!`
