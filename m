From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Wed, 22 Dec 2021 01:51:29 +0000
Message-ID: <147426.c999220167@nixpkgs.nixlore.dev>
In-Reply-To: <147426@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#issuecomment-999220167
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `python3Packages.grpcio-status` fetch for you? On `staging` and `staging-next` it fails for me as:
> 
> ```
> $ nix build -f. python3Packages.grpcio-status -L
> grpcio-status> trying https://files.pythonhosted.org/packages/source/g/grpcio-status/grpcio-status-1.43.0.tar.gz
> grpcio-status>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> grpcio-status>                                  Dload  Upload   Total   Spent    Left  Speed
> grpcio-status>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> grpcio-status> 100  8686  100  8686    0     0  54978      0 --:--:-- --:--:-- --:--:-- 54978
> error: hash mismatch in fixed-output derivation '/nix/store/3pajxzh43idqywpp65gqcs72i17mix0d-grpcio-status-1.43.0.tar.gz.drv':
>          specified: sha256-JVM8TWXX1ROmOPDEuIsrZnAOO/Q+aZWlWjvRXsC3eQI=
>             got:    sha256-IXWQBvNqf/v/GH1BkfQRjActiqn6aCOhGq14QqPGzNA=
> error: 1 dependencies of derivation '/nix/store/nl5jvlc1wygk4bnpiqmdxwhyfn6icvkg-python3.9-grpcio-status-1.43.0.drv' failed to build
> ```

it inherits from grpc, so unless there's an update for that packge as well, just updating the grpc package will fail
