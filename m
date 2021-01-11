From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Mon, 11 Jan 2021 20:38:52 +0000
Message-ID: <91825.c758208988@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#issuecomment-758208988
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, the issue is that it builds fine, but fails with an assert at runtime:

```
$ ./results/bee/bin/bee version
panic: qtls.ConnectionState not compatible with tls.ConnectionState
```

the actual issue we are facing is discussed here: https://github.com/lucas-clemente/quic-go/issues/2614

according to this, it should work using `go_1_14`, but i couldn't find a way to specify the exact golang version to be used.

but on the other hand, if i check out the version from the bee repo, then i can build it using golang 1.15, which is strange to me.

```
$ go version
go version go1.15.5 linux/amd64

[nix-shell:~/workspace/ethereum/bee]$ git status
HEAD detached at v0.4.1

[nix-shell:~/workspace/ethereum/bee]$ ./dist/bee version
0.4.1-4b98b68
```

maybe it's because buildGoModule is not building with the exact same dependencies as a `make binary` in the checked out sources? it may be related to what's discussed here (long): https://github.com/NixOS/nixpkgs/issues/84826

FTR, this is the default.nix that i tried:

```
{ stdenv, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "bee";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "ethersphere";
    repo = "bee";
    rev = "v${version}";
    sha256 = "1bmgbav52pcb5p7cgq9756512fzfqhjybyr0dv538plkqx47mpv7";
  };

  vendorSha256 = "0j393va4jrg9q3wlc9mgkbpgnn2w2s3k2hcn8phzj8d5fl4n4v2h";

  subPackages = [ "cmd/bee" ];  

  meta = with stdenv.lib; {
    homepage = "https://swarm-gateways.net/bzz:/docs.swarm.eth/";
    description = "Ethereum Swarm Bee";
    license = with licenses; [ bsd3 ];
    maintainers = with maintainers; [ paulperegud ];
  };
}
```
