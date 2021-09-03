From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Fri, 03 Sep 2021 11:22:57 +0000
Message-ID: <136478.rc701813380@nixpkgs.nixlore.dev>
In-Reply-To: <136478.rc701266991@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev> <136478.rc701266991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#discussion_r701813380
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -124,10 +64,41 @@ sub boolIsTrue {
> [...]
> +        or die "Unable to escape $path!\n";
> +    my $escaped = join "", <$cmd>;
> +    chomp $escaped;
> +    close $cmd or die;
> +    return $escaped;
> +}
> +
> +sub unique {

Fixed in https://github.com/Mic92/nixpkgs/commit/8ca649124dfeca49660aceeb0f37de7180dfc285
but let's introduce this later.
