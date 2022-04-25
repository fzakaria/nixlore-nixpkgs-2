From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarm: add entries to passthru
Date: Mon, 25 Apr 2022 14:39:31 +0000
Message-ID: <170048.rc857705428@nixpkgs.nixlore.dev>
In-Reply-To: <170048.patch.a93aed5bab97@nixpkgs.nixlore.dev>
References: <170048@nixpkgs.nixlore.dev> <170048.patch.a93aed5bab97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170048#discussion_r857705428
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -472,14 +472,18 @@ rec {
> [...]
> -          mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
> -          ln -s ${lib.escapeShellArg x.path} ${lib.escapeShellArg x.name}
> -      '') entries}
> -    '';
> +   linkFarm = name: entries: runCommand name {
> +     preferLocalBuild = true;
> +     allowSubstitutes = false;
> +     passthru = lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries);

```suggestion
     passthru.entries = lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries);
```

Now you can get all entries and use other attrs without ambiguity.

Would be nice to support attrsets as the `entries` argument for consistency.
