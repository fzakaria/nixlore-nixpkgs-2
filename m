From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mkDefault over the common config
Date: Fri, 19 Feb 2021 16:13:10 +0000
Message-ID: <106395.c782175417@nixpkgs.nixlore.dev>
In-Reply-To: <106395@nixpkgs.nixlore.dev>
References: <106395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106395#issuecomment-782175417
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least we can test for something like this:

```
      with subtest("Check CONFIG_INET_DIAG is disabled"):
          machine.succeed("zcat /proc/config.gz | grep CONFIG_INET_DIAG=n")
          machine.fail("${pkgs.iproute2}/bin/ss")
```

And we'll need `latestKernel.hardened` to pass. 
Looks like `virtio_scsi` is missing, I think that's what you meant by "it breaks boot"?
