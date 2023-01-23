From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nar-serve: fix failure
Date: Mon, 23 Jan 2023 23:25:12 +0000
Message-ID: <179492.rc1084673835@nixpkgs.nixlore.dev>
In-Reply-To: <179492.rc909376146@nixpkgs.nixlore.dev>
References: <179492@nixpkgs.nixlore.dev> <179492.rc909376146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179492#discussion_r1084673835
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
> @@ -41,7 +42,7 @@ import ./make-test-python.nix (
>        drvHash = drvName.split("-")[0]
>        server.wait_for_unit("nar-serve.service")
>        server.succeed(
> -          "curl -o hello -f http://localhost:8383/nix/store/{}/bin/hello".format(drvHash)
> +          "curl -o hello -f http://localhost:8383/{}/bin/hello".format(drvHash)

The test is still failing on master. The path
```python
"http://localhost:8383/nix/store/{}/bin/hello".format(drvHash)
```
still doesn't work but
```python
"http://localhost:8383/store/{}/bin/hello".format(drvHash)
```
and
```python
"http://localhost:8383/{}/bin/hello".format(drvHash)
```
do both work. I'm not sure which path is supposed to be the correct one.

cc @Rizary @kalbasit (as you were pinged by @roberth before)
