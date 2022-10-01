From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 01 Oct 2022 19:22:47 +0000
Message-ID: <191369.rc985135538@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc985134688@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc985134688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r985135538
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
> @@ -62,7 +62,7 @@ let
>        return 1
>      }
>  
> -    tags=$($version_lister --pname=$pname --attr-path=$attr_path --file="${fileForGitCommands}") || exit 1
> +    tags=$(sh -c "$version_lister --pname=$pname --attr-path=$attr_path --file=\"${fileForGitCommands}\"") || exit 1

The previous version was incorrect for running shell commands:

```ShellSession
$ cmd="echo 'foo   bar'"

$ echo "$(sh -c "$cmd")"
foo   bar

$ echo "$($cmd)"
'foo bar'
```

Maybe there is a nicer way to run commands?
