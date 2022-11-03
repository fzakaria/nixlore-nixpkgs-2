From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Thu, 03 Nov 2022 14:17:23 +0000
Message-ID: <199077.rc1012963145@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012963145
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

After thinking about it more, we should really be more careful with this PR. Syncthing is a distributed service, and debugging those is extremely painful. I've messed around with Syncthing lately, believe me, you don't want to debug it. I would really prefer it if we used a softer transition.

> In this case, if we wanted to require `path` to be absolute it would look like this:
> 
> * Warn when a relative path is passed, instructing the user to convert it to an absolute path by adding a `/` in front
> * Wait at least one release, after which the warning can be turned into an error
> * Wait at least one release, ideally more, before the error message is removed. At that point we may introduce relative paths again.

I think this is a good suggestion. We can do the following:

-  If the path is absolute, leave it as is
- If the path begins with a `~/`, leave it as is (it will be relative to the `dataDir`)
- If it's neither (for example, `path = "foo";`), convert it to absolute path (`path = "/foo";`) and throw a warning
- Document the behavior above
- Write tests for all three cases

That way, we aren't doing any breaking changes. After one release we can turn the warning into an error. After one more release we introduce relative paths. We can also do it sooner or later, it really depends.

There's also a good reason to do that: Syncthing doesn't actually have any paths that look like `foo/bar`; it only has paths `/foo/bar` and `~/foo/bar`. We aren't solving a Syncthing problem here. We are solving a minor UX problem for NixOS. It is important to not break configs in order to achieve better UX, since having breaking changes is not really a good UX, **ESPECIALLY** if they are silent.
