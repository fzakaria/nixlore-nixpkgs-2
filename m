From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Steam games require unbundled/hashed ca-certs for TLS handshake
Date: Sat, 08 Feb 2025 16:09:55 +0000
Message-ID: <230575.c2645811970@nixpkgs.nixlore.dev>
In-Reply-To: <230575@nixpkgs.nixlore.dev>
References: <230575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230575#issuecomment-2645811970
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the current workaround that I use, based on @qubitnano 's fix to add a `cacert.hashed` output:

```nix
environment.etc = let
  hashed = "${pkgs.cacert.hashed}/etc/ssl/certs";
in lib.mapAttrs' (name: _: {
  name = "ssl/certs/${name}";
  value = {
    source = "${hashed}/${name}";
  };
}) (builtins.readDir hashed);
```

Unfortunately it uses IFD, see https://github.com/NixOS/nixpkgs/pull/303265#issuecomment-2567088849
