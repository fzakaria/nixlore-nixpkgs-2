From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Wed, 15 Mar 2023 22:38:29 +0000
Message-ID: <203976.c1470936398@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1470936398
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. It definitely seems to be trying to use a non-existent `etc/ssl/certs` dir in the openssl directory in the nix store:

```
[22:18:02:047] [42704:42718] [ERROR][com.freerdp.core.gateway.http] - 401690765E7F0000:error:80000002:system library:file_open:No such file or directory:providers/implementations/storemgmt/file_store.c:267:calling stat(/nix/store/4mxnw95jcm5a27qk60z7yc0gvxp42b9a-openssl-3.0.7/etc/ssl/certs)

ls /nix/store/4mxnw95jcm5a27qk60z7yc0gvxp42b9a-openssl-3.0.7/etc/ssl/certs
ls: cannot access '/nix/store/4mxnw95jcm5a27qk60z7yc0gvxp42b9a-openssl-3.0.7/etc/ssl/certs': No such file or directory
```

I worked around it temporarily with the following overlay:

```
self: super: {                                                                                                                                                                                                             
  freerdp = super.freerdp.override {                                                                                                                                                                                        
    openssl = self.openssl_1_1;                                                                                                                                                                                             
  };                                                                                                                                                                                                                        
}
```

In terms of root cause, I haven't investigated in detail, but I wonder if it also makes sense to patch `X509_CERT_DIR` as well as `X509_CERT_FILE` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/use-etc-ssl-certs.patch#L8), since it looks like we're rming the dir in the openssl postInstall: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/default.nix#L198
