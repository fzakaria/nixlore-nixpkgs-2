From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: Stop prefixing PATH with kubernetes-helm
Date: Wed, 12 Jan 2022 16:01:03 +0000
Message-ID: <144863.c1011196047@nixpkgs.nixlore.dev>
In-Reply-To: <144863@nixpkgs.nixlore.dev>
References: <144863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144863#issuecomment-1011196047
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this makes helm plugins useless.

How do you figure? We have been using this for some time as follows:

```nix
let
  my-helm =  pkgs.wrapHelm pkgs.kubernetes-helm {
    plugins = with pkgs.kubernetes-helmPlugins; [
      helm-diff helm-secrets
    ];
  };
  my-helmfile = pkgs.helmfile.override {
    kubernetes-helm = my-helm;
  };
in
my-helmfile
```

Prior to this change you could create a predictable, hermetic `helmfile` like that. In the end, I suppose I can achieve similar results by ensuring the desired version of `helm` is on the `PATH` at runtime, but I prefer the way it used to be.
