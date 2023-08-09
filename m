From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Wed, 09 Aug 2023 21:03:14 +0000
Message-ID: <217768.c1672145841@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1672145841
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@icodeforyou-dot-net that error looks like you don't have a recent enough nixpkgs. Could you share what you tried?

By default `kubernetes-helm-wrapped` does not include any plugins and `helmfile-wrapped` reads `kubernetes-helm-wrapped.passthru.pluginsDir`. Here's a minimal working example which should hopefully point you in the right direction. 

**flake.nix:**
```nix
{
  description = "A very basic flake";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/697d5360";

  outputs = { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
        overlays = [
          self.overlays.default
        ];
        system = "x86_64-linux";
      };
    in
    {
      overlays.default = final: prev: {
        kubernetes-helm-wrapped = prev.wrapHelm prev.kubernetes-helm {
          plugins = with prev.kubernetes-helmPlugins; [
            helm-diff
            helm-unittest
          ];
        };
      };

      devShells.x86_64-linux.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [
          helmfile-wrapped
          kubernetes-helm-wrapped
        ];
      };
    };
}

```

**helmfile.yaml:**

```yaml
releases:
  - name: example
    version: 15.1.2
    chart: oci://registry-1.docker.io/bitnamicharts/nginx
```

Wrapped Helm knows about its plugins. This is nothing new.

```
λ nix develop -c helm plugin list --debug
plugin_list.go:35: [debug] pluginDirs: /nix/store/5sqj0gspblsli631fhdq3dzplcl8393j-helm-plugins
NAME    	VERSION	DESCRIPTION                                                                         
diff    	3.8.1  	Preview helm upgrade changes as a diff                                              
unittest	0.3.3  	Unit test for helm chart in YAML with ease to keep your chart functional and robust.
```

With access to a Kubernetes cluster and `~/.kube/config` set up correctly, `helmfile diff` works too, since I've added it to `kubernetes-helm-wrapped` whose `passthru.pluginsDir` is passed to `helmfile-wrapped` by default.

```
λ helmfile diff
Pulling registry-1.docker.io/bitnamicharts/nginx:15.1.2
Comparing release=example, chart=/tmp/nix-shell.xOTfsn/helmfile96282263/example/nginx/15.1.2/nginx
********************

	Release was not present in Helm.  Diff will show entire contents as new.

********************
...
```
