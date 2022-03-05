From: "blobcode" <blobcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx no index for virtualhost
Date: Sat, 05 Mar 2022 02:22:26 +0000
Message-ID: <162840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162840
X-GitHub-Login: blobcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the nginx package
### Expected behavior
virtual hosts should be able to have an index assigned to them, for example
```
services.nginx = {
enable = true;
virtualHosts.default = {
    index = "index.php";
  };
};
```
This would result in an nginx.conf of (for example)
```
...
        server {
                listen 0.0.0.0:80 ;
                listen [::0]:80 ;
                server_name default ;
                root /nix/store/rjrbyzasdhjvv038dg3hc27j3jdc7z5v-src;
                index index.php;
                location / {
                        ...
                }
        }
...
```

This is currently not possible, however is a feature of nginx normally.

### Notify maintainers
@erikarvstedt 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 11 paths will be fetched (46.82 MiB download, 214.07 MiB unpacked):
  /nix/store/2qwnn6lizc9d119kp3zig3q19gbfm4n6-gcc-wrapper-10.3.0
  /nix/store/3jnlimdcwxm7a9w8dji20nr9v6lmpcwx-expand-response-params
  /nix/store/6r5h4h7nqx73m87j5b9sjwy2x9kyri0k-gcc-10.3.0
  /nix/store/977rrqjf3hfda1qbqlpp2pz22m6phczy-bash-interactive-5.1-p8-dev
  /nix/store/bqmg7l0jn6nhgjlfc981g1imzb6ny8xl-patchelf-0.13
  /nix/store/h19zwlkrp6b0hp3ypbqdcggnyarn3af6-binutils-2.35.2
  /nix/store/mnm45njs9m6yk0szy7lv9cbfj59n1ajv-linux-headers-5.14
  /nix/store/msncxcf5lgy5by9cqjyxchxd26x47d64-gnumake-4.3
  /nix/store/msy4nj4gscw9csc82labx0xvh7vqlfif-glibc-2.33-117-dev
  /nix/store/spm7d6ncyx2k5w8yl6clzynv2s4wf1kp-binutils-wrapper-2.35.2
  /nix/store/z7wz8q1i0j4jmfpn87wpakwma6q0k90n-stdenv-linux
copying path '/nix/store/977rrqjf3hfda1qbqlpp2pz22m6phczy-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3jnlimdcwxm7a9w8dji20nr9v6lmpcwx-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/h19zwlkrp6b0hp3ypbqdcggnyarn3af6-binutils-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/msncxcf5lgy5by9cqjyxchxd26x47d64-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/mnm45njs9m6yk0szy7lv9cbfj59n1ajv-linux-headers-5.14' from 'https://cache.nixos.org'...
copying path '/nix/store/bqmg7l0jn6nhgjlfc981g1imzb6ny8xl-patchelf-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/msy4nj4gscw9csc82labx0xvh7vqlfif-glibc-2.33-117-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6r5h4h7nqx73m87j5b9sjwy2x9kyri0k-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/spm7d6ncyx2k5w8yl6clzynv2s4wf1kp-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2qwnn6lizc9d119kp3zig3q19gbfm4n6-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z7wz8q1i0j4jmfpn87wpakwma6q0k90n-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162840
