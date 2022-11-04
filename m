From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Fri, 04 Nov 2022 17:17:53 +0000
Message-ID: <199077.rc1014283534@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1014283534
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -216,7 +216,9 @@ in {
>                default = name;
>                description = lib.mdDoc ''
>                  The path to the folder which should be shared.
> -              '';
> +                If it is not an absolute path, it is relative to
> +                [dataDir](#opt-services.syncthing.dataDir).
> +              '';  # because the working directory is set to `dataDir`

> I don't want to write code that judges whether a path is relative

Neither do I, lmao. But I think the whole procedure boils down to checking if the string starts with `~/`, and then checking if the string minus the starting `~` is a valid `types.path`. If it turns out to be too hard, then I'm fine with ditching the `~` idea.

> I suggest using `types.path` and removing the default value. This would throw an error for anyone using a relative path or one starting with `~`. For 23.05, the default can be set to `cfg.dataDir + "/" + name`.

Then we wouldn't be supporting all of the upstream semantics for no reason other than "we didn't care enough". It's fine: care is a limited resource, but we also would also create some edge cases like this:
```nix
"nested-directory" = {
  path = "/var/lib/syncthing/parent-directory/nested-directory";
  # or path = "${services.syncthing.dataDir}/parent-directory/nested-directory";
};
```
While we could otherwise use this:
```nix
"nested-directory" = {
  path = "~/parent-directory/nested-directory";
};
```
Don't get me wrong, this is not a HUGE deal. But we might as well do our best while we're at it, right?
