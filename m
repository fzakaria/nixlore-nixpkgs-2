From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman.socket failed when running podman with -v $XDG_RUNTIME_DIR/podman/podman.sock
Date: Wed, 16 Nov 2022 19:09:19 +0000
Message-ID: <201538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201538
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to pass the user's podman.sock to podman container

### Steps To Reproduce
my configuration.nix
```
virtualisation = {
    ## setup podman
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.dnsname.enable = true;
    };
```

start podman socket as simple (no root) user


```console
[user@nixos:~]$ systemctl --user start podman.socket
```

run docker image for testing purpose

```console
[user@nixos:~]$ podman run -it --name test --rm -v $XDG_RUNTIME_DIR/podman/podman.sock:/var/run/docker.sock docker.io/docker
```
it will failed the podman.socket service

![image](https://user-images.githubusercontent.com/115271718/202270221-adf8439b-b17f-4273-80d2-26dc7bd72d6f.png)

and so i can't use the `docker ps` command to show running docker container in the host from the inside the container

![image](https://user-images.githubusercontent.com/115271718/202270544-cceac6f9-47a9-4869-a16d-78adc03c169b.png)


### Expected behavior

`docker ps` should return the actual running container

![image](https://user-images.githubusercontent.com/115271718/202270785-20a44026-c169-4728-aedc-75aeb47f5a2c.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201538
