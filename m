From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gns3-server Docker resources missing execute permission
Date: Thu, 31 Aug 2023 13:19:28 +0000
Message-ID: <252569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252569
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gns3 with Docker is currently broken on 23.05. Starting any Docker appliance fail with the following error:

Docker has returned an error: 400 failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: exec: "/gns3/init.sh": permission denied: unknown

In the gns3-server package there is a folder mounted to every Docker container started with gns3 to provide init scripts. For some reason, the scripts are missing the execute permission.

The files that miss the flag are in
- `$out/lib/python3.10/site-packages/gns3server/compute/docker/resources`
- `$out/lib/python3.10/site-packages/gns3server/compute/docker/resources/bin`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open GNS3
2. In the preferences, add a Docker appliance with the `alpine` image for example
3. Drag the appliance in the project
4. Start the appliance

### Expected behavior
The Docker appliances should start normally.


### Notify maintainers
@anthonyroussel 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.20230703.aed4b19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252569
