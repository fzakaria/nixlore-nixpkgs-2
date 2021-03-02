From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 13:36:11 +0000
Message-ID: <114787.c788913775@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-788913775
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the correct version of Hello world is the following:
```
module leftpad where

open import IO
open import Level

main = run {0ℓ} (putStrLn "Hello, World!")
```
And also you need an `.agda-lib` file in the project root:
```
name: <library name>
depend:
    standard-library
include: src
```
