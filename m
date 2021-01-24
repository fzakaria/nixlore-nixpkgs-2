From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: add dev-with-plugins
Date: Sun, 24 Jan 2021 11:05:04 +0000
Message-ID: <110658.rc563274987@nixpkgs.nixlore.dev>
In-Reply-To: <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
References: <110658@nixpkgs.nixlore.dev> <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110658#discussion_r563274987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -52,4 +69,45 @@
> [...]
> +      owner = "benoit-pierre";
> +      repo = "plover_plugins_manager";
> +      rev = "7f697da4a97cf92eeb639742a115a89887155c90";
> +      sha256 = "152c02anzzvk2a5mgsnlmc1bc48lhgqf58rw2z6ir1x5carpzm91";
> +    };
> +
> +    # apply nix sys.path wrapper to plugin manager's python call
> +    postPatch = "patch -p1 <${./plugins-manager.patch}";

```suggestion
    postPatch = ''
      patch -p1 <${./plugins-manager.patch}
    '';
```
Why are you not using the patch in patches? It should support all options.
