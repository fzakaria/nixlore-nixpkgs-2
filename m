From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Fri, 20 Nov 2020 22:47:20 +0000
Message-ID: <103393.c731445957@nixpkgs.nixlore.dev>
In-Reply-To: <103393@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#issuecomment-731445957
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot Thanks again for that fix, it enabled us to move to the next step!

The next error is the following
```
Nov 20 22:12:39 nixos-cloud-test vector[6138]: Nov 20 22:12:39.808 ERROR vector::topology: Configuration error: Source "input": data_dir "/var/lib/vector/" does not exist
```

After looking a little bit, vector needs to have a writable folder
https://vector.dev/docs/reference/sources/journald/#checkpointing
by default it's "/var/lib/vector".
There are two ways to configure it apparently. I think as a first step, it would be better to just enable the global config to be changeable.
I was thinking of writing something like
`        dataDir = attrByPath [ "settings" "dataDir" ] "/var/lib/vector" cfg;`
and then in the serviceConfig
`        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${dataDir}";`
but of course then I get
```
Nov 20 22:39:07 nixos-cloud-test mkdir[9467]: /nix/store/ffw9vziqw2p4rpm2zwgi5r3ymynd54d8-coreutils-8.32/bin/mkdir: cannot create directory ‘/var/lib/vector’: Permission denied
```

I'm wondering what is the way to do this usually on nix? Is using the "/var/lib/vector" folder a bad idea?
should another folder be used?
Is using the ExecStartPre the right place to `mkdir -p`?
@aanderse perhaps you have an opinion on this.
