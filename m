From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: Stop prefixing PATH with kubernetes-helm
Date: Thu, 13 Jan 2022 03:31:30 +0000
Message-ID: <144863.c1011753570@nixpkgs.nixlore.dev>
In-Reply-To: <144863@nixpkgs.nixlore.dev>
References: <144863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144863#issuecomment-1011753570
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, overriding `kubernetes-helm` will cause `helmfile` go recompilation.

If you want to wrap `helmfile` with `helm`, you can now use:

```
let
  my-helm = pkgs.wrapHelm pkgs.kubernetes-helm {
    plugins = with pkgs.kubernetes-helmPlugins; [
      helm-diff helm-secrets
    ];
  };
  my-helmfile = pkgs.runCommandNoCC "helmfile" { buildInputs = [ pkgs.makeWrapper ]; } ''
    makeWrapper ${pkgs.helmfile}/bin/helmfile $out/bin/helmfile \
      --prefix PATH : ${pkgs.lib.makeBinPath [ my-helm ]}
  '';
in
  my-helmfile
```

This does not cause recompilation.
