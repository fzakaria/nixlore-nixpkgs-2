From: "levigross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remmina fails to connect to RDP
Date: Wed, 19 Apr 2023 01:17:37 +0000
Message-ID: <226962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226962
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Remmina fails to connect to RDP gateway when because it cannot find the openssl cert store.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Remmina
2. Connect to an RDP server via the RDP gateway
3.  Observe the following error

```

[21:05:30:674] [675899:676070] [ERROR][com.freerdp.core] - freerdp_tcp_connect:freerdp_set_last_error_ex ERRCONNECT_DNS_NAME_NOT_FOUND [0x00020005]
[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core.gateway.http] - http_response_recv: Retries exceeded
[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core.gateway.http] - C0862BCEFA7F0000:error:16000069:STORE routines:ossl_store_get0_loader_int:unregistered scheme:crypto/store/store_register.c:237:scheme=file

[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core.gateway.http] - C0862BCEFA7F0000:error:80000002:system library:file_open:No such file or directory:providers/implementations/storemgmt/file_store.c:267:calling stat(/nix/store/ijk9j536zs30kha06rr966gplwxd7fbg-openssl-3.0.8/etc/ssl/certs)

[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core.nego] - Protocol Security Negotiation Failure
[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core] - rdp_client_connect:freerdp_set_last_error_ex ERRCONNECT_SECURITY_NEGO_CONNECT_FAILED [0x0002000C]
[21:05:30:764] [675899:676070] [ERROR][com.freerdp.core.connection] - Error: protocol security negotiation or connection failure
```

### Expected behavior
The application should use the systems cert store when connecting to external sources. 

### Additional context
When I run the remmina with `SSL_CERT_DIR="/etc/ssl/certs/"` the application works.  

### Notify maintainers

@melsigl 
@ryantm

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 22.11 (Raccoon), 22.11.3781.cd749f58ba8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Random Thoughts

I want to help solve this issue, can someone please help me write the patch? (I would like to contribute more to nixpkgs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226962
