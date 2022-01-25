From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix missing opensc reference
Date: Tue, 25 Jan 2022 23:08:16 +0000
Message-ID: <156730.rc792197697@nixpkgs.nixlore.dev>
In-Reply-To: <156730.patch.544bd81969fe@nixpkgs.nixlore.dev>
References: <156730@nixpkgs.nixlore.dev> <156730.patch.544bd81969fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156730#discussion_r792197697
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''

BTW the whole hook could be written like

```nix
postPatch = optionalString withPkcs11 ''
  doSomething
'';
```

and avoid this weird imbricated set of double single-quotes
