From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Fri, 11 Dec 2020 09:04:54 +0000
Message-ID: <106546.rc540793412@nixpkgs.nixlore.dev>
In-Reply-To: <106546.patch.01e683b0d075@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev> <106546.patch.01e683b0d075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#discussion_r540793412
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-w"
> +    "-s"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Version=v${version}"
> +  ];
> +

Is there a reason that you're copying the podman/cri-o wrapper rather than having a basic wrapper?

```suggestion

  postInstall = ''
    wrapProgram $out/bin/nerdctl \
      --prefix PATH : ${lib.makeBinPath [ buildkit ]} \
      --prefix CNI_PATH : "${cni-plugins}/bin"
  '';
```
