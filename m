From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.hocker-fetchdocker
Date: Sun, 23 Aug 2020 17:23:49 +0000
Message-ID: <96076.rc475243946@nixpkgs.nixlore.dev>
In-Reply-To: <96076.patch.aa55b14beba7@nixpkgs.nixlore.dev>
References: <96076@nixpkgs.nixlore.dev> <96076.patch.aa55b14beba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96076#discussion_r475243946
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hocker-fetchdocker/default.nix b/nixos/tests/hocker-fetchdocker/default.nix
> @@ -1,15 +1,16 @@
> [...]
>  
>    testScript = ''
> -    startAll;
> +    start_all()
>  
> -    $machine->waitForUnit("sockets.target");
> -    $machine->waitUntilSucceeds("docker run registry-1.docker.io/v2/library/hello-world:latest");
> +    machine.waitForUnit("sockets.target")

```suggestion
    machine.wait_for_unit("sockets.target")
```
