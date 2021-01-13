From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Wed, 13 Jan 2021 06:36:40 +0000
Message-ID: <108516.c759239521@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-759239521
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting `PYTHONPATH` appears to solve this issue:

```console
$ nix-shell aws-sam-cli awscli2 --run 'unset PYTHONPATH; aws --version'
aws-cli/2.1.17 Python/3.8.6 Linux/5.10.5 source/x86_64.nixos.21 prompt/off
```
