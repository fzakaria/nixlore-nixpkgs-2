From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] am2r: init at 29
Date: Fri, 25 Nov 2022 15:52:42 +0000
Message-ID: <186726.c1327648231@nixpkgs.nixlore.dev>
In-Reply-To: <186726@nixpkgs.nixlore.dev>
References: <186726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186726#issuecomment-1327648231
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Miepee I did actually update the branch to fix the Mesa problem, but PRs don't update any more once closed, meaning that the correct link to look is [this](https://github.com/SuperSamus/nixpkgs/tree/am2r).

About the AM2R launcher. The problem isn't the AppImage per se, it's the fact that NixOS doesn't respect FHS, meaning that dependencies need to be either (simplified):
- Linked during the build. Nix does it by itself, but AM2RLauncher doesn't ([yet](https://github.com/AM2R-Community-Developers/AM2RLauncher/blob/main/AM2RLauncher/AM2RLauncherLib/Profile.cs#L483)).
- Put in a sandbox, in order to create a FHS environment for them.

Meaning that in order to package AM2RLauncher what needs to be done is:
- Create a FHS environment for the old 32 bit libraries, some of them I think aren't even packaged here anymore (I don't think it's possible to include libraries that aren't packaged). (Not necessary if AM2RLauncher starts using `patchelf`)
- Patch the launcher to launch the AppImage with `appimage-run` (which isn't the lightest dependency). Also, I never tested whether AM2R's AppImage works with `appimage-run`.
- If one of them is impossible, patch AM2R launcher to disable the option to (not) use an AppImage (to force using the one that works).

In short... I don't think it's worth it.

Anyway, mods shouldn't need any intervention (aside from cases like Multitroid which require an extra application), and they don't even need to be included on nixpkgs: a user could simply do something like:

```nix
environment.systemPackages = [
    (am2r.override { customClient = /path/to/mod ;})  # You can also use builtins.fetchurl and others
];
```

(In my version, I also made the executable name dependent on the package name, meaning that it could be overwritten in order to allow for multiple mods to be installed. This PR doesn't. (It's one of the things I meant with "maybe you could take something from it".))
