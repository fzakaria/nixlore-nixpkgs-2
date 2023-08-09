From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Wed, 09 Aug 2023 21:22:57 +0000
Message-ID: <217768.c1672169108@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1672169108
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach might be something like this.

```nix
{ helmfile-wrapped, kubernetes-helm, kubernetes-helmPlugins, mkShell, wrapHelm }:

let
  myHelm = wrapHelm kubernetes-helm {
    plugins = with kubernetes-helmPlugins; [
      helm-diff
    ];
  };

  myHelmfile = helmfile-wrapped.override {
    inherit (myHelm.passthru) pluginsDir;
  };
in
mkShell {
  nativeBuildInputs = [
    myHelm
    myHelmfile
  ];
}
```
