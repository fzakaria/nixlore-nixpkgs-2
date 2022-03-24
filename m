From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Thu, 24 Mar 2022 21:27:05 +0000
Message-ID: <165488.c1078393052@nixpkgs.nixlore.dev>
In-Reply-To: <165488@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#issuecomment-1078393052
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please call the top-level attr something other than just `bin` if you can? I imagine merging something like this might bite a lot of users that do things like:
```Nix
{ pkgs, ... }:
let
  bin = pkgs.callPackage ./my-bin { };
in
{
  foo = with pkgs; [
    bin
    python
    node
  ];
}
```
