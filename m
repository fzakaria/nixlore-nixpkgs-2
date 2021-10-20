From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate aws-crt-cpp
Date: Wed, 20 Oct 2021 08:13:52 +0000
Message-ID: <142306.c947432932@nixpkgs.nixlore.dev>
In-Reply-To: <142306@nixpkgs.nixlore.dev>
References: <142306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142306#issuecomment-947432932
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No need to address this here, but can you think of an installCheck for nix that will check for AWS support, without needing internet access?
> 
> perhaps use minio? to check generic s3?

The only thing I can think of, is to check for the error message, e.g.

```
nix copy --to s3://my-cache $(which nix) 2>&1 | grep -qF "error: AWS error fetching 'nix-cache-info'"
nix copy --to s3://my-cache $(which nix) 2>&1 | ! grep -qF "error: don't know how to open Nix store 's3://my-cache'"
```
