From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmfile: set HELM_PLUGINS if pluginsDir is given
Date: Mon, 22 May 2023 17:08:04 +0000
Message-ID: <231312.c1557592291@nixpkgs.nixlore.dev>
In-Reply-To: <231312@nixpkgs.nixlore.dev>
References: <231312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231312#issuecomment-1557592291
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Staberinde, thanks for the feedback. Re: out-of-the-box functionality. Currently, `kubernetes-helm` doesn't wrap any plugins and doesn't expose `passthru.pluginsDir`. I think that's how it should be. But perhaps we should add a top-level `helmfile-wrapped` like this.
```nix
{
  helmfile-wrapped = callPackage ../applications/networking/cluster/helmfile {
    pluginsDir = kubernetes-helm-wrapped.passthru.pluginsDir;
  };
}
```

But even `kubernetes-helm-wrapped` doesn't come with any plugins by default...

My thinking was that users would wrap their own helm derivation and pass that to helmfile. Something like this.
```nix
final: prev:
rec {
  myHelm = prev.wrapHelm prev.kubernetes-helm {
    plugins = with prev.kubernetes-helmPlugins; [
      helm-diff
      helm-secrets
    ];
  };
  myHelmfile = prev.helmfile.override {
    inherit (myHelm.passthru) pluginsDir;
  };
}
```

What do you think?
