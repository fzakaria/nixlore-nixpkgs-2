From: "dpetran" <dpetran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foundationdb java client native library missing
Date: Mon, 10 Jul 2023 03:05:39 +0000
Message-ID: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576
X-GitHub-Login: dpetran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to connect to a running foundationdb cluster with the java client library produces a java.lang.UnsatisfiedLinkError while trying to initialize the com.apple.foundationdb.FDB class.

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure and start the foundationdb service
```
foundationdb = {
      enable = true;
      package = pkgs.fdbPackages.foundationdb71;
 };
```
2. verify that the cluster is running with fdbcli
```
fdb> status

Using cluster file `/etc/foundationdb/fdb.cluster'.

Configuration:
  Redundancy mode        - single
  Storage engine         - ssd-2
  Coordinators           - 1
  Usable Regions         - 1

Cluster:
  FoundationDB processes - 1
  Zones                  - 1
  Machines               - 1
  Memory availability    - 8.0 GB per process on machine with least available
  Fault Tolerance        - 0 machines
  Server time            - 07/09/23 21:45:07

Data:
  Replication health     - Healthy
  Moving data            - 0.000 GB
  Sum of key-value sizes - 0 MB
  Disk space used        - 210 MB

Operating space:
  Storage server         - 715.8 GB free on most full server
  Log server             - 715.8 GB free on most full server

Workload:
  Read rate              - 16 Hz
  Write rate             - 0 Hz
  Transactions started   - 5 Hz
  Transactions committed - 0 Hz
  Conflict rate          - 0 Hz

Backup and DR:
  Running backups        - 0
  Running DRs            - 0

Client time: 07/09/23 21:45:07

```
3. set up a clojure shell
```
nix-shell -p clojure
```
4. try to use the java client by running this clojure command at the shell:
```
clj -Sdeps '{:deps {org.foundationdb/fdb-java {:mvn/version "7.1.30"}}}' -e '(com.apple.foundationdb.FDB/selectAPIVersion 7130)'
```
5. observe the link error get produced at runtime:
```
Execution error (UnsatisfiedLinkError) at jdk.internal.loader.NativeLibraries/load (NativeLibraries.java:-2).
/tmp/fdb_java14609399059907539626.library: libfdb_c.so: cannot open shared object file: No such file or directory
```

### Expected behavior
No UnsatisfiedLinkError should be produced.


### Additional context
I'm unsure that the problem resides with the nixos package, I've never tried using native libraries from the JVM before, so there may be a step that I'm missing.

### Notify maintainers
@thoughtpolice @lostnet  

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.05 (Stoat), 23.05.997.ddf4688dc7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242576
