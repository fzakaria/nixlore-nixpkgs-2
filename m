From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy should expose http3 option, or allow writing `servers` early (`experimental_http3` just broke).
Date: Sun, 02 Jan 2022 10:54:25 +0000
Message-ID: <153192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153192
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating Nix Caddy broke a previously working config with the following error:

```
Jan 02 11:40:11 central caddy[2908575]: {"level":"info","ts":1641120011.2144563,"msg":"using provided configuration","config_file":"/nix/store/dnhq1ajwj5bs3dgd00r3gzhi3f5xq3m5-Caddyfile-formatted","config_adapter":"caddyfile"}
Jan 02 11:40:11 central caddy[2908575]: validate: adapting config using caddyfile: server block without any key is global configuration, and if used, it must be first
Jan 02 11:40:11 central systemd[1]: caddy.service: Control process exited, code=exited, status=1/FAILURE
Jan 02 11:40:11 central systemd[1]: caddy.service: Failed with result 'exit-code'.
Jan 02 11:40:11 central systemd[1]: Failed to start Caddy.
```

This is caused by Nix writing a `Caddyfile-formatted` starting with

```
{
        acme_ca https://acme-v02.api.letsencrypt.org/directory
        log {
                level ERROR
        }
}

{
        servers {
                protocol {
                        experimental_http3
                }
        }
}
```
Where the block containing `acme_ca` is written by Nix, while the one containing `servers` comes from `extraConfig`. Since the latest update it appears to be impossible to enable `experimental_http3` as Caddy wants that first (see the error message), but Nix will always start writing `acme_ca` and `log`.

Ideally Nix should expose a `http3` option, or let me add things to the top of the file. 



### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable an `extraConfig` with 
    ```
    servers {
        protocol {
            experimental_http3
        }
    }
    ```
2. Rebuild

### Expected behavior
Enabling `experimental_http3` should be possible. 


### Notify maintainers
@aanderse @Br1ght0ne @kalbasit 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@central:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/w14py6k30j21z8rnymcj8dsjcm9cxkqi-bash-interactive-5.1-p12-dev
copying path '/nix/store/w14py6k30j21z8rnymcj8dsjcm9cxkqi-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.78, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre342264.5b091d4fbe3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153192
