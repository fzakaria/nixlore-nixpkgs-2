From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Sat, 04 Feb 2023 13:53:08 +0000
Message-ID: <214438.rc1096539637@nixpkgs.nixlore.dev>
In-Reply-To: <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1096539637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,6 +1,49 @@
> [...]
> +        tar --sort=name --hard-dereference -cf $out .
> +        '';
> +    in pkgs.dockerTools.buildImage {
> +      fromImage = repeatedRootfsDiffs;
> +      name = "repeated-layer-test";
> +      copyToRoot = pkgs.bash;
> +      # A runAsRoot script is required to force previous layers to be unpacked
> +      runAsRoot = "";

Make sure that it isn't accidentally optimized away. Also logging this seems nice of the test needs to be debugged.

```suggestion
      runAsRoot = ''
        echo 'runAsRoot has run.'
      '';
```
