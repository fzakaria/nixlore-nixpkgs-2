From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stunnel: duplicate option supported in upstream configuration not possible via Nix
Date: Sat, 18 Mar 2023 18:00:13 +0000
Message-ID: <221884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221884
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is no way to specify stunnel options multiple times.
Options which are affected are *for instance*: `checkHost` and `socket`.
The *systemd* related options usually handle this by passing lists to the options, this does not work in the *stunnel* module.

### Steps To Reproduce

The following configuration:

```nix
services.stunnel.servers.myServer = {
  accept = 1337;
  connect = 1338;
  cert = "/var/lib/acme/${config.networking.fqdn}/cert.pem";
  key = "/var/lib/acme/${config.networking.fqdn}/key.pem";
  
  CAFile = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
  
  checkHost = [ "host1.example.com" "host2.example.com" ];
  
  socket = [ "l:TCP_NODELAY=1" "r:TCP_NODELAY=1" ];
  sslVersion = "TLSv1.3";
  
  verifyChain = true;
};
```

### Expected behavior

The generated configuration includes these two sections:

```text
checkHost = host1.example.com
checkHost = host2.example.com
```

```text
socket = l:TCP_NODELAY=1
socket = r:TCP_NODELAY=1
```

### Actual Behaviour

```text
[ERROR]   stderr) error: A definition for option `services.stunnel.servers.myServer.checkHost' is not of type `null or boolean or signed integer or string'. Definition values:
[ERROR]   stderr)        - In `/nix/store/aqx5j3f00i8njjrj5qacj3vhlkp6s58i-source/[…].nix':
[ERROR]   stderr)            [
[ERROR]   stderr)              "host1.example.com"
[ERROR]   stderr)              "host2.example.com"
[ERROR]   stderr)            ]
[ERROR]   stderr) (use '--show-trace' to show detailed location information)
```

### Additional context

The [upstream documentation (stunnel(8))](https://manpages.org/stunnel/8) describes the following option:

> checkHost = HOST
>
>    host of the peer certificate subject
>
>    Multiple checkHost options are allowed in a single service section. Certificates are accepted if no checkHost option was specified, or the host name of the peer certificate matches any of the hosts specified with checkHost.
>
>    This option requires OpenSSL 1.0.2 or later. 

This option on the server-side allows multiple hostnames to be specified for instance for SAN-based mTLS authentication with multiple clients.
For instance my mail setup has two OpenSMTPD servers and two Dovecot servers, the Dovecot servers have their LMTP sockets exposed via stunnel, however they only accept valid PKI certificates for the SANs of the SMTP servers (i.e. public Let's Encrypt certificates are used and their SAN is checked exactly like it would be in client mode).
As there are two OpenSMTPD servers this requires two `checkHost` options.

### Notify maintainers

- @lschuermann
- @dasJ

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221884
