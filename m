From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman unable to find OCI runtime
Date: Wed, 26 Mar 2025 14:08:43 +0000
Message-ID: <226849.c2754564992@nixpkgs.nixlore.dev>
In-Reply-To: <226849@nixpkgs.nixlore.dev>
References: <226849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226849#issuecomment-2754564992
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> systemctl --user status podman.socket
> systemctl --user status podman.service
> ```

```
> systemctl --user status podman.socket

● podman.socket - Podman API Socket
     Loaded: loaded (/etc/systemd/user/podman.socket; enabled; preset: ignored)
    Drop-In: /nix/store/nh82xwrgrzxzr0qfzpr8i4y1jbh7h4ya-user-units/podman.socket.d
             └─overrides.conf
     Active: active (listening) since Tue 2025-03-25 14:59:24 +08; 1 day 7h ago
 Invocation: 56197003d71b42aca258e15a03a95baa
   Triggers: ● podman.service
       Docs: man:podman-system-service(1)
     Listen: /run/user/1000/podman/podman.sock (Stream)
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/podman.socket

Mar 25 14:59:24 hastur systemd[1084]: Listening on Podman API Socket.

> systemctl --user status podman.service

○ podman.service - Podman API Service
     Loaded: loaded (/etc/systemd/user/podman.service; linked-runtime; preset: ignored)
    Drop-In: /nix/store/nh82xwrgrzxzr0qfzpr8i4y1jbh7h4ya-user-units/podman.service.d
             └─overrides.conf
     Active: inactive (dead)
TriggeredBy: ● podman.socket
       Docs: man:podman-system-service(1)
```

```
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250324.621f886`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/134gdza1f45s4ng4b80zf7s4s4bvr6cm-source`
```


```nix
  virtualisation.oci-containers.containers.linkwarden = {
    image = "ghcr.io/linkwarden/linkwarden:latest";
    extraOptions = [
      # "--pull=always"
    ];
    networks = [ "pasta:--map-gw" ];
    podman = {
      user = "linkwarden";
      sdnotify = "healthy";
    };

    environment = {

    };
    ports = [
      "3004:3000"
    ];
    volumes = [
      "/var/lib/linkwarden:/data/data"
    ];
  };
  users.groups.linkwarden = { };
  users.users.linkwarden = {
    isSystemUser = true;
    group = "linkwarden";
    home = "/var/lib/linkwarden";
    linger = true;
    createHome = true;
    subUidRanges = [
      {
        count = 65536;
        startUid = 2147483646;
      }
    ];
    subGidRanges = [
      {
        count = 65536;
        startGid = 2147483647;
      }
    ];
  };
```

More detail about the service unit log:

```
Mar 26 22:09:48 eihort podman-linkwarden-post-stop[45788]: time="2025-03-26T22:09:48+08:00" level=warning msg="RunRoot is pointing to a path (/run/user/980/containers) which is not writable. Most likely podman will fail."
Mar 26 22:09:48 eihort podman-linkwarden-post-stop[45788]: Error: default OCI runtime "crun" not found: invalid argument
Mar 26 22:09:48 eihort systemd[1]: podman-linkwarden.service: Control process exited, code=exited, status=125/n/a
```
