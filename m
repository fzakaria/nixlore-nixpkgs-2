From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse plugins don't always resolve properly via dropins
Date: Tue, 19 Oct 2021 09:30:17 +0000
Message-ID: <142191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142191
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `eclipseWithPlugins` mechanism uses dropins to set up an Eclipse installation with a given set of plugins. When eclipse launches there is a "reconciler" that attempts to wire these plugins up with their dependencies, but unfortunately sometimes it fails.

Take the following expression as an example:

```
(with eclipses; eclipseWithPlugins {
      eclipse = eclipse-rcp;
      plugins = [
        (plugins.buildEclipseUpdateSite rec {
          name = "Bndtools";
	  version = "6.0.0";
          src = fetchzip {
            stripRoot = false;
            url = "https://repo1.maven.org/maven2/org/bndtools/org.bndtools.p2/${version}/org.bndtools.p2-${version}.jar#bndtools.zip";
            sha256 = "07v4v587684232bkisw8y8p3338q0h0nmvwb2d1bhsrwg73crjsj";
          };
        })
      ];
    })
```

If you build this derivation and launch eclipse with the following options:

`eclipse -clean -console -consoleLog -debug ~/.options`

Where the `.options` file contains the following lines:

```
org.eclipse.equinox.p2.core/debug=true
org.eclipse.equinox.p2.core/reconciler=true
```

Then you should see the following error:

```
!ENTRY org.eclipse.equinox.p2.director 2 0 2021-10-19 09:46:30.050
!MESSAGE Problems resolving provisioning plan.
!SUBENTRY 1 org.eclipse.equinox.p2.director 2 0 2021-10-19 09:46:30.051
!MESSAGE Unable to satisfy dependency from bndtools.core 6.0.0.202110041835 to osgi.service; (objectClass=aQute.bnd.build.Workspace).
```

If, however, you install the same plugins normally using p2 then everything works just fine! I believe this is a limitation of the dropins model, and so a different approach is required from the current `eclipseWithPlugins`.

To dive a little deeper into the example, the `aQute.bnd.build`package is exported by the `biz.aQute.bndlib` plugin, which is included in the update site we configured. But eclipse already includes an earlier version of this plugin which is not compatible (`5.3.0` instead of `6.0.0`). I believe this is the cause of the problem. When you launch eclipse with dropins, there is a "reconciler" which attempts to wire them all up, but I suspect that it is limited in that it must allow existing plugins to take precedence over dropins. Anyone with deeper knowledge of p2 may be able to offer a more definitive diagnosis.

I am already using something which works, and imo it is simpler than `eclipseWithPlugins` as it leverages the p2 director to do all of the heavy lifting. There are two downsides that I can see:
- There is less sharing between eclipse derivations so more disk space is taken up in general.
- The system *may* not be backwards compatible with `eclipseWithPlugins`, so users may have to change their setups.

But there are also two benefits:
- Correctness! Combinations of plugins which previously did not work can now work.
- Higher degree of control, users can list *which* plugins and features they want from a p2 repo, rather than the current system which just installs everything.

I hope there is interest in this! I am more than happy to submit a PR and am semi-confident I can work the solution into a shape that is at least partially backwards compatible.

@bjornfor 
@stumoss 
@romildo 
@rycee 
@jerith666

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142191
