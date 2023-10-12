From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Thu, 12 Oct 2023 21:41:35 +0000
Message-ID: <253203.rc1357453554@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1323369540@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1323369540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1357453554
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  steam-run,
> +  patchelf,
> +  fetchFromGitHub,
> +  makeDesktopItem }:
> +
> +buildDotnetModule rec {
> +  pname = "AM2RLauncher";
> +  version = "2.3.0";

Unfortunately, it looks like NuGet doesn't play nicely with non-semver values of `version`. When I try `version = "unstable-2023-10-12"`, I get the following build error:

```
error: builder for '/nix/store/qy41fia5d91nn3qfwa58y2hn005z3m83-am2r-launcher-unstable-2023-10-12.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/hdgissird7hpfn8860dqkvazni29ykvm-source
       > source root is source
       > patching sources
       > applying patch /nix/store/66i1s7gz5zw0mpvndid6xr1l3bk8738l-steam-run-binary.patch
       > patching file AM2RLauncher/AM2RLauncherLib/Profile.cs
       > configuring
       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       > /nix/store/dn7x9k9gy7xrnl92phh66i8j3yh0vj5s-dotnet-sdk-6.0.408/sdk/6.0.408/NuGet.targets(132,5): error : 'unstable-2023-10-12' is not a valid version string. (Parameter 'value') [/build/source/AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj]
       For full logs, run 'nix log /nix/store/qy41fia5d91nn3qfwa58y2hn005z3m83-am2r-launcher-unstable-2023-10-12.drv'.
```

I can contact the maintainers and see if they are willing to do a minor version bump for this package, however.
