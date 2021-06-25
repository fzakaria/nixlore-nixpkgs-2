From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 10:01:14 +0000
Message-ID: <128052.rc658647641@nixpkgs.nixlore.dev>
In-Reply-To: <128052.patch.c6ff243b2dc5@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev> <128052.patch.c6ff243b2dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#discussion_r658647641
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ qemu ]}
> +    installShellCompletion --cmd limactl \
> +      --bash <($out/bin/limactl completion bash)
> +    runHook postInstall
> +  '';
> +
> +  installPhaseCheck = ''
> +    $out/bin/limactl prune 2>&1

Shouldn't really matter as we set $HOME during the build but using a non destructive test is probably safer.

```suggestion
    USER=nix $out/bin/limactl validate examples/default.yaml
```

USER needs to be set.
```
FATA[0000] failed to load YAML file "examples/default.yaml": internal error (not an error of YAML): user: Current requires cgo or $USER set in environment
```
