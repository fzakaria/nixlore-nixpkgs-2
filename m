From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fix darwin build
Date: Sat, 10 Sep 2022 13:54:35 +0000
Message-ID: <189222.rc967656337@nixpkgs.nixlore.dev>
In-Reply-To: <189222.patch.099df1f9acb7@nixpkgs.nixlore.dev>
References: <189222@nixpkgs.nixlore.dev> <189222.patch.099df1f9acb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189222#discussion_r967656337
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -361,6 +361,12 @@ in
>      buildInputs = [ which v8 python2 ];
>      buildFlags = [ "--with-system-v8=true" ];
>      dontBuild = false;
> +    # The gem includes broken symlinks which are ignored during unpacking, but
> +    # then fail during build. Since the content is missing anyway, touching the
> +    # files is enough to unblock the build.
> +    preBuild = ''
> +      touch vendor/depot_tools/cbuildbot vendor/depot_tools/chrome_set_ver vendor/depot_tools/cros_sdk

I'll wait for ofborg builds to verify all systems are ok with this. Without the touch, we get:
```
WARNING:  libv8-8.4.255.0 ships with a dangling symlink named vendor/depot_tools/cbuildbot pointing to missing vendor/depot_tools/cros file. Ignoring
WARNING:  libv8-8.4.255.0 ships with a dangling symlink named vendor/depot_tools/chrome_set_ver pointing to missing vendor/depot_tools/cros file. Ignoring
WARNING:  libv8-8.4.255.0 ships with a dangling symlink named vendor/depot_tools/cros_sdk pointing to missing vendor/depot_tools/cros file. Ignoring
```
and then
```
ERROR:  While executing gem ... (Gem::InvalidSpecificationException)
    ["vendor/depot_tools/cbuildbot", "vendor/depot_tools/chrome_set_ver", "vendor/depot_tools/cros_sdk"] are not files
```

Better solutions welcome.
