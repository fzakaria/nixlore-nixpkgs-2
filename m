From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 15:26:35 +0000
Message-ID: <174072.rc879590367@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.6cee98c8e59b@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.6cee98c8e59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879590367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbmuxd/default.nix b/pkgs/development/libraries/libusbmuxd/default.nix
> @@ -1,24 +1,44 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ libplist ];
> +  # write version including last tagged release so downstream package version
> +  # checks will pass
> +  postPatch = ''
> +    echo '2.0.2-${version}' > .tarball-version

I worry that this will get out of date. As an alternative, we might want to use the version format from https://github.com/NixOS/rfcs/pull/107 (`1.0.0+date=2022-05-04`) and add update script to keep it up to date:

```
  passthru = {
    updateScript = unstableGitUpdater {
      stableVersion = true;
    };
  };
```
