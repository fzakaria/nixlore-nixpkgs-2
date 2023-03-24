From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 24 Mar 2023 11:11:21 +0000
Message-ID: <221862.rc1147435654@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1147435654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  src = with sourcesPath; fetchzip {
> +    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${tarname}";
> +    inherit hash;
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook # Fix error: GLib-GIO-ERROR **: No GSettings schemas are installed on the system

```suggestion
    wrapGAppsHook
```
we don't need to comment that, it is well known that apps using gnome libs require this hook
