From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Mon, 07 Mar 2022 11:15:05 +0000
Message-ID: <163069.rc820606979@nixpkgs.nixlore.dev>
In-Reply-To: <163069.rc820601349@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev> <163069.rc820601349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#discussion_r820606979
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -226,10 +239,20 @@ sub unrecord_unit {
> [...]
> +        AllowIsolate CollectMode
> +        SourcePath
> +    );
>  
>      my $comp_array = sub {
>        my ($a, $b) = @_;
> -      return join("\0", @{$a}) eq join("\0", @{$b});
> +      return join("\0", @{$a}) eq join "\0", @{$b};

That is a very good question. It's because of https://metacpan.org/pod/Perl::Critic::Policy::CodeLayout::ProhibitParensWithBuiltins

Now since there is no requirement to be 100% critic-compatible: Do you think we should just ignore this one rule in general? I somewhat understand their argument but when nesting builtin functions (like `join(split(…`) the code quickly becomes less readable imo
If you think we should ignore the rule I will rebase out that change
