From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mill: allow to override jre/jdk easily
Date: Wed, 02 Mar 2022 09:58:59 +0000
Message-ID: <162471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162471
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

I have a dev-shell where I would like to override the Java version of multiple packages, to ensure they all use the same one. Unfortunately, there's no easy way to do this with `mill` other than overriding the `installPhase` as follows:

I think this is because at the `top-level/all-packages.nix`, the `jre` version is being hard-coded.

```nix
mill = callPackage ../development/tools/build-managers/mill {
  jre = jre8;
}
```
 
If this is hard-coded to `jre8`, I believe it would be better to make it an attribute of the derivation itself, unless it's being done this way for some reasons I'm missing.

### Workaround

To work-around the issue, we have two options. The first one is to override `jre8`.

```nix
mill-overlay = f: p: {
  jre8 = p.jdk17_headless;
}
```

But it feels wrong to set `jre8` to `jdk17`. This could create conflict with other packages.

The second option is to override the `installPhase`, but it's not great.

```nix
mill-overlay = f: p: {
  mill = p.mill.overrideAttrs (old: {
    installPhase = ''
      runHook preInstall
      install -Dm555 "$src" "$out/bin/.mill-wrapped"
      # can't use wrapProgram because it sets --argv0
      makeWrapper "$out/bin/.mill-wrapped" "$out/bin/mill" \
        --prefix PATH : "${p.jdk17_headless}/bin" \
        --set JAVA_HOME "${p.jdk17_headless}"
      runHook postInstall
    '';
  });
}
```

### Proposed solution

If we add a `jre` attribute to the [mill derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/mill/default.nix), we could override it as follows instead. 

```nix
mill-overlay = f: p: {
  mill = p.mill.overrideAttrs (old: {
    jre = p.jdk11;
  });
}
```

If the idea sounds, I'd be happy to submit a PR with the changes. /cc @scalavision

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162471
