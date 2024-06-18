From: "mobergmann" <mobergmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cplex: download url for source package is outdated, package not compatible with newer versions
Date: Tue, 18 Jun 2024 13:30:04 +0000
Message-ID: <194585.c2176109144@nixpkgs.nixlore.dev>
In-Reply-To: <194585@nixpkgs.nixlore.dev>
References: <194585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194585#issuecomment-2176109144
X-GitHub-Login: mobergmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently experiencing the same error. When using the latest version of CPLEX (which is, to my knowledge, 22.11), I get the following error:
```
~ nix-shell -p cplex                                               
this derivation will be built:
  /nix/store/74rblwrqb245kkm4p525rahnzapfj6pl-cplex-128.drv
building '/nix/store/74rblwrqb245kkm4p525rahnzapfj6pl-cplex-128.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
JRE libraries are missing or not compatible....
Exiting....
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: dropIconThemeCache
Running phase: glibPreFixupPhase
Running phase: fixupPhase
patchelf: getting info about '/nix/store/ipr15pyg66wngwc88rrvlysq3w2mznm9-cplex-128/opl/bin/x86-64_linux/oplrun': No such file or directory
error: builder for '/nix/store/74rblwrqb245kkm4p525rahnzapfj6pl-cplex-128.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > JRE libraries are missing or not compatible....
       > Exiting....
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Running phase: dropIconThemeCache
       > Running phase: glibPreFixupPhase
       > Running phase: fixupPhase
       > patchelf: getting info about '/nix/store/ipr15pyg66wngwc88rrvlysq3w2mznm9-cplex-128/opl/bin/x86-64_linux/oplrun': No such file or directory
       For full logs, run 'nix log /nix/store/74rblwrqb245kkm4p525rahnzapfj6pl-cplex-128.drv'.

~ nix log /nix/store/74rblwrqb245kkm4p525rahnzapfj6pl-cplex-128.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
JRE libraries are missing or not compatible....
Exiting....
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
patchelf: getting info about '/nix/store/ipr15pyg66wngwc88rrvlysq3w2mznm9-cplex-128/opl/bin/x86-64_linux/oplrun': No such file or directory

```

It was working with CPLEX Version 20.10 on NixOS 23.11, but with the update to NixOS 24.05 I now get the below error. I guess this is due to an updated java dependency, which is incompatible with the CPLEX Version.
```
~ nix-shell -p cplex                                               
this derivation will be built:
  /nix/store/mxf2wi28qvv61pr6b0ipssr884mzz6gc-cplex-128.drv
building '/nix/store/mxf2wi28qvv61pr6b0ipssr884mzz6gc-cplex-128.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Error: Could not find or load main class com.zerog.lax.LAX
Caused by: java.lang.ClassNotFoundException: com.zerog.lax.LAX
error: builder for '/nix/store/mxf2wi28qvv61pr6b0ipssr884mzz6gc-cplex-128.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Error: Could not find or load main class com.zerog.lax.LAX
       > Caused by: java.lang.ClassNotFoundException: com.zerog.lax.LAX
       For full logs, run 'nix log /nix/store/mxf2wi28qvv61pr6b0ipssr884mzz6gc-cplex-128.drv'.

~ nix log /nix/store/mxf2wi28qvv61pr6b0ipssr884mzz6gc-cplex-128.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Error: Could not find or load main class com.zerog.lax.LAX
Caused by: java.lang.ClassNotFoundException: com.zerog.lax.LAX
```
