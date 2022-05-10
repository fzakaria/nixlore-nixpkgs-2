From: "ethinx" <ethinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Tue, 10 May 2022 12:59:44 +0000
Message-ID: <169118.c1122357860@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-1122357860
X-GitHub-Login: ethinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By following the https://github.com/containers/podman/issues/12379#issuecomment-1005455529, add more details about the workaround here:

1. `~/.config/containers/containers.conf` is toml file and add `helper_binaries_dir = ["/Users/ethinx/.nix-profile/bin"]` directly

```toml
[engine]
  helper_binaries_dir = ["/Users/ethinx/.nix-profile/bin"]
```

2. init the podman machine

```
podman machine init
```

3. Then the file `~/.config/containers/podman/machine/qemu/podman-machine-default.json` will be created and modify as the comment

change the `edk2-aarch64-core.fd`

```
"file=edk2-aarch64-code.fd,if=pflash,format=raw,readonly=on"
```
 to abspath in `/nix/store`
```
"file=/nix/store/7rw7cya4jac4jkzb6h4p76gzhbq3jjl3-qemu-7.0.0/share/qemu/edk2-aarch64-code.fd,if=pflash,format=raw,readonly=on"
```

Now you could start the machine

```
podman machine start
```
