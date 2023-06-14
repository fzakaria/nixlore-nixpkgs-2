From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: init at 1.0.115
Date: Wed, 14 Jun 2023 16:42:59 +0000
Message-ID: <237747.rc1229904022@nixpkgs.nixlore.dev>
In-Reply-To: <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
References: <237747@nixpkgs.nixlore.dev> <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237747#discussion_r1229904022
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # aligns the binary with what is expected from go-ios
> +    mv $out/bin/go-ios $out/bin/ios
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "This is an operating system independent implementation of iOS device features. You can run UI tests, launch or kill apps, install apps etc. with it.";

E.g.

```suggestion
    description = "An operating system independent implementation of iOS device features";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description and https://github.com/NixOS/nixpkgs/blob/0138c0f6edc6cc5cdc2f3894a1adc3e0ace4ce1a/CONTRIBUTING.md#submitting-changes
