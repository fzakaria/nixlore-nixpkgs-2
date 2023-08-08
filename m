From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Tue, 08 Aug 2023 23:00:55 +0000
Message-ID: <229542.c1670424226@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1670424226
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I have made some progress, but looks like I'm still missing something.

Sorry for hijacking this thread, please feel free to point me to another place if continuing here is not appropriate.

I follow what is documented [here](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder):
1. I do `nix run nixpkgs#darwin.linux-builder` and get to the builder prompt, I leave it running there
2. I add the lines to `nix.conf` (note this is a symlink from previous `darwin-rebuild`s that set options there, but I overwrite it for the bootstrapping)
3. Create `/etc/ssh/ssh_config.d/100-linux-builder.conf` with the same contents so I can find the machine
4. I restart the Nix daemon
5. Then I run the `darwin-rebuild ...` from my flake and it succeeds

**At this point, can I quit the builder that I set up at step 1 and run the flake as long as the launchd service is enabled?** There's `org.nixos.darwin-builder` running when I do `launchctl list`, but if I try to create a VM having quitted the builder created in step 1 it fails with:

```console
$ nix run '.#darwinVM'
cannot build on 'ssh://ssh://builder@localhost': error: failed to start SSH connection to '//ssh://
builder@localhost': ssh: connect to host localhost port 22: Connection refused
Failed to find a machine for remote build!
derivation: 5q9bymmyqffl17wcdfk8hgixdvjlxn8p-ensure-all-wrappers-paths-exist.drv
required (system, features): (aarch64-linux, [])
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 4, [benchmark, big-parallel, kvm], [])
Failed to find a machine for remote build!
derivation: 90d8hpx9qqm2nyv2xfbww0z9k6d9x9x7-users-groups.json.drv
required (system, features): (aarch64-linux, [])
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 4, [benchmark, big-parallel, kvm], [])
error: a 'aarch64-linux' with features {} is required to build '/nix/store/5q9bymmyqffl17wcdfk8hgix
dvjlxn8p-ensure-all-wrappers-paths-exist.drv', but I am a 'aarch64-darwin' with features {benchmark
, big-parallel, nixos-test}
```

I notice the `ssh://ssh://` at the first line and try to edit the launchd service by removing the protocol: `hostName = "builder@localhost";` on `nix.buildMachines`. I rebuild successfully, but I still cannot reach the builder:

```console
$ nix run '.#darwinVM'
cannot build on 'ssh://builder@localhost': error: failed to start SSH connection to 'builder@localh
ost': ssh: connect to host localhost port 22: Connection refused
Failed to find a machine for remote build!
derivation: 5q9bymmyqffl17wcdfk8hgixdvjlxn8p-ensure-all-wrappers-paths-exist.drv
required (system, features): (aarch64-linux, [])
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 4, [benchmark, big-parallel, kvm], [])
Failed to find a machine for remote build!
derivation: 90d8hpx9qqm2nyv2xfbww0z9k6d9x9x7-users-groups.json.drv
required (system, features): (aarch64-linux, [])
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 4, [benchmark, big-parallel, kvm], [])
error: a 'aarch64-linux' with features {} is required to build '/nix/store/5q9bymmyqffl17wcdfk8hgix
dvjlxn8p-ensure-all-wrappers-paths-exist.drv', but I am a 'aarch64-darwin' with features {benchmark
, big-parallel, nixos-test}
```

Ports `22` and `31022` seem to not be in use (checking with `lsof`) so the builder is not actually running?

What am I missing here?
