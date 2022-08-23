From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 02:32:58 +0000
Message-ID: <182889.c1223450886@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223450886
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't compile `nix` with sandbox enabled (to apply the patch):

```
libc++abi: libc++abi: terminating with uncaught exception of type nix::SysError: error: getting status of /System/Library/LaunchDaemons/com.apple.oahd.plist: Operation not permittedterminating with uncaug
ht exception of type nix::SysError: error: getting status of /System/Library/LaunchDaemons/com.apple.oahd.plist: Operation not permitted

/nix/store/hwd2fz24km8w0rawk4cqkrl75007gfkf-bash-5.1-p16/bin/bash: line 1: 40056 Abort trap: 6           env -i HOME=/dummy NIX_CONF_DIR=/dummy NIX_SSL_CERT_FILE=/dummy/no-ca-bundle.crt NIX_STATE_DIR=/dum
my NIX_CONFIG='cores = 0' /nix/store/lw3fkq29vacslwai4vqmpkw1ir4n26d9-nix-2.10.3/bin/nix __dump-args > doc/manual/nix.json.tmp
/nix/store/hwd2fz24km8w0rawk4cqkrl75007gfkf-bash-5.1-p16/bin/bash: line 1: 40057 Abort trap: 6           env -i HOME=/dummy NIX_CONF_DIR=/dummy NIX_SSL_CERT_FILE=/dummy/no-ca-bundle.crt NIX_STATE_DIR=/dum
my NIX_CONFIG='cores = 0' /nix/store/lw3fkq29vacslwai4vqmpkw1ir4n26d9-nix-2.10.3/bin/nix show-config --json --experimental-features nix-command > doc/manual/conf-file.json.tmp
make: *** [doc/manual/local.mk:57: doc/manual/nix.json] Error 134
make: *** Waiting for unfinished jobs....
make: *** [doc/manual/local.mk:61: doc/manual/conf-file.json] Error 134
error: builder for '/nix/store/4i33hw6aq1xpmvwycrm86c6x0zbfv8zw-nix-2.10.3.drv' failed with exit code 2
```

Trying again with sandbox disabled.
