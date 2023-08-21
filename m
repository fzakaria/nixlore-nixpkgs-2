From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Add submenu for each generation with specialisation
Date: Mon, 21 Aug 2023 19:37:06 +0000
Message-ID: <245739.rc1300565082@nixpkgs.nixlore.dev>
In-Reply-To: <245739.rc1299577485@nixpkgs.nixlore.dev>
References: <245739@nixpkgs.nixlore.dev> <245739.rc1299577485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245739#discussion_r1300565082
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -516,38 +516,53 @@ sub addEntry {
> [...]
> -# Add default entries.
> -$conf .= "$extraEntries\n" if $extraEntriesBeforeNixOS;
> +    # Do not search for grand children
> +    my @links = sort (glob "$path/specialisation/*");
>  
> -addEntry("@distroName@ - Default", $defaultConfig, $entryOptions, 1);
> +    if (scalar(@links) != 0) {
> +        $conf .= "submenu \"Submenu for $name$nameSuffix\" --class submenu {\n";

There's still the question about how to handle these...

In my opinion the "Submenu for" prefix becomes extra-redundant given that in my experience, it is quite rare to have only a couple generations with specialisations... In my use-case, they are used for a long time.

But I do agree that there needs to be a signal helping the user know "this one is a submenu, this one is not".

Any thoughts?
