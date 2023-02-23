From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Thu, 23 Feb 2023 15:05:32 +0000
Message-ID: <217768.c1441945285@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1441945285
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if the wrapper exposed `passtrhu.plugginsDir` you could just set the env var `HELM_PLUGINS` for the whole shell

Or this should work?
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  helm-plugins-dir = pkgs.symlinkJoin {
    name = "helm-plugins";
    paths = with pkgs.kubernetes-helmPlugins; [
      helm-diff
      helm-secrets
    ];
  };
in
pkgs.mkShell {
  shellHook = ''
    export HELM_PLUGINS="${helm-plugins-dir}"
  '';
  buildInputs = [
    pkgs.kubernetes-helm
    pkgs.helmfile
  ];
```
