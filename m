From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Fix backslashes in unit names
Date: Thu, 17 Feb 2022 12:57:00 +0000
Message-ID: <160458.rc809019884@nixpkgs.nixlore.dev>
In-Reply-To: <160458.rc809005649@nixpkgs.nixlore.dev>
References: <160458@nixpkgs.nixlore.dev> <160458.rc809005649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160458#discussion_r809019884
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -173,13 +173,18 @@ sub parseSystemdIni {
> [...]
>      # Parse the main unit and all overrides
> -    my %unitData;
> -    parseSystemdIni(\%unitData, $_) for glob("${unitPath}{,.d/*.conf}");
> -    return %unitData;
> +    my %unit_data;
> +    # Replace \ with \\ so glob() still works with units that have a \ in them
> +    # Valid characters in unit names are ASCII letters, digits, ":", "-", "_", ".", and "\"
> +    $unit_path =~ s/\\/\\\\/gmsx;

Yes you are right, none of these are needed. But:
- https://metacpan.org/pod/Perl::Critic::Policy::RegularExpressions::RequireLineBoundaryMatching
- https://metacpan.org/pod/Perl::Critic::Policy::RegularExpressions::RequireDotMatchAnything
- https://metacpan.org/pod/Perl::Critic::Policy::RegularExpressions::RequireExtendedFormatting

Should I still remove them? I don't think they cause any issues when they are present
