From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Thu, 07 Oct 2021 08:09:12 +0000
Message-ID: <111194.c937555863@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-937555863
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe instead of NIX_GLIBC_NSS_PATH we could use a generic environment variable as suggested in https://gist.github.com/Infinisil/3366e7dfc9a01f6eeb25b5cb475cc585 (and then look for out-hash/nss and nss relative to the directories in that variable).

As this need keeps coming up, it makes sense to have a single well-understood escape hatch that is common for each use-case. I'd rather avoid the proliferation of NIX_SOMETHING_PATH env vars for each thing. A single `NIX_PIVOT_PATH=/some/path` with the `${out-hash}` mechanism that can be utilized as a search path for locales, opengl, nss, certificates seems good. A system admin on non-NixOS can add this to `/etc/environment` as needed. The tooling to create these dirs is a good barrier to limit its accidental use. (ref: https://gist.github.com/Infinisil/3366e7dfc9a01f6eeb25b5cb475cc585)

> The use of /nix/run rather than /run is because the user may have write access to /nix but not to /run. On NixOS, it's intended than /nix/run is a symlink / bind-mount to /run.

Random thought about the default value: With the generic pivot approach one can imagine a default re-using the specialisation mechanism at `/nix/var/nix/profiles/system/specialisation/HASH` (pivots sound like a specialisation for a specific package). A bit less hacky is to use a new directory in that profile at `/nix/var/nix/profiles/system/pivot/HASH`. So NixOS can declare these if desired, or can do `ln -s /run $out/pivot/HASH`. Non-NixOS can create this special system profile and subdirs using any profile generation tooling with Nix, or it can be manually symlink'd in /nix directory by adventurous sysadmins. Example for NixOS:
```
  system.extraSystemBuilderCmds = with builtins; let
    glibcPath = elemAt (split "-" (baseNameOf pkgs.glibc.outPath)) 0;
  in ''
      mkdir $out/pivot
      ln -s ${pkgs.nss_ldap}/lib $out/pivot/${glibcPath}
    '';
};
```
This would have the default for NIX_PIVOT_PATH be `/nix/var/nix/profiles/system/pivot`.

---

Security considerations?

---

This overall issue may need an RFC?
