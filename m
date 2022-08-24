From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add required argv0 to wrapper.
Date: Wed, 24 Aug 2022 00:46:55 +0000
Message-ID: <188108.rc953216772@nixpkgs.nixlore.dev>
In-Reply-To: <188108.patch.5d5481fc5604@nixpkgs.nixlore.dev>
References: <188108@nixpkgs.nixlore.dev> <188108.patch.5d5481fc5604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188108#discussion_r953216772
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
> @@ -74,6 +74,7 @@ in runCommand podman.name {
>    ln -s ${podman-unwrapped}/lib $out/lib
>    ln -s ${podman-unwrapped}/share $out/share
>    makeWrapper ${podman-unwrapped}/bin/podman $out/bin/podman \
> +    --argv0 $out/bin/podman \

Does this work?

```suggestion
    --inherit-argv0 \
```
