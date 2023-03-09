From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Thu, 09 Mar 2023 15:04:44 +0000
Message-ID: <215905.rc1131162491@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1131162491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      # Manifest
> +      sed -i "s!/usr/libexec!$out/bin!" manifests/linux.json
> +      install -Dm644 manifests/linux.json $out/lib/mozilla/native-messaging-hosts/firefoxpwa.json
> +
> +      # Completions
> +      installShellCompletion --bash $target/completions/firefoxpwa.bash
> +      installShellCompletion --fish $target/completions/firefoxpwa.fish
> +      installShellCompletion --zsh $target/completions/_firefoxpwa

```suggestion
      installShellCompletion --cmd firefoxpwa \
        --bash $target/completions/firefoxpwa.bash \
        --fish $target/completions/firefoxpwa.fish \
        --zsh $target/completions/_firefoxpwa
```
