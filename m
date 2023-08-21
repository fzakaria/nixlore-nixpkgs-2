From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Add submenu for each generation with specialisation
Date: Mon, 21 Aug 2023 04:01:01 +0000
Message-ID: <245739.rc1299577485@nixpkgs.nixlore.dev>
In-Reply-To: <245739.patch.a39526b3ef44@nixpkgs.nixlore.dev>
References: <245739@nixpkgs.nixlore.dev> <245739.patch.a39526b3ef44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245739#discussion_r1299577485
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

I'm not fond of adding "Submenu for" to every generations. Though I agree there needs to be a way to determine whether or not this is going to boot a system of go into a submenu.

The phrasing could be "Specialisations for ...", but still a bit cumbersome to me.

Maybe a symbol? Unicode would work on default configs, but not if the user uses other fonts. So let's keep it simple :(.

```suggestion
        $conf .= "submenu \"$name$nameSuffix >\" --class submenu {\n";
```

Not sure what else other than a `>` at the end could work here.
