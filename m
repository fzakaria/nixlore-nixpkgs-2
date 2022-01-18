From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Tue, 18 Jan 2022 10:15:38 +0000
Message-ID: <153228.rc786601689@nixpkgs.nixlore.dev>
In-Reply-To: <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r786601689
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # $lazbuild components/lclextensions/lclextensions_package_doublecmd.lpk  # doesn't seem to be necessary?
> +    $lazbuild components/multithreadprocs/multithreadprocslaz.lpk
> +    $lazbuild components/synunihighlighter/synuni.lpk
> +    $lazbuild components/viewer/viewerpackage.lpk
> +    # $lazbuild components/virtualtreeview/virtualtreeview_package_doublecmd.lpk  # doesn't seem to be necessary?
> +
> +    # this will replace cmdbox in the next release
> +    # $lazbuild components/virtualterminal/virtualterminal.lpk

```suggestion
    lazbuild --lazarusdir=${lazarus}/share/lazarus --pcp=./lazarus --ws=${widgetset} \
      components/chsdet/chsdet.lpk \
      components/CmdLine/cmdbox.lpk \
      components/multithreadprocs/multithreadprocslaz.lpk \
      components/dcpcrypt/dcpcrypt.lpk \
      components/doublecmd/doublecmd_common.lpk \
      components/KASToolBar/kascomp.lpk \
      components/viewer/viewerpackage.lpk \
      components/gifanim/pkg_gifanim.lpk \
      components/synunihighlighter/synuni.lpk \
      src/doublecmd.lpi
```
