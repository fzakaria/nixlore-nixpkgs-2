From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 10 Apr 2021 08:47:27 +0000
Message-ID: <118921.rc611017999@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc611005644@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc611005644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611017999
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +  installPhase = ''
> +    for f in daemon daemon-tty daemonded nacl_loader nacl_helper_bootstrap; do
> +      install -Dm0755 -t $out/lib/ $f
> +    done
> +    install -Dm0644 -t $out/lib/ irt_core-x86_64.nexe
> +
> +    mkdir $out/bin/
> +    cat > $out/bin/daemon-unwrapped <<-EOT

I've reworked the "call stack" so that it is now

```
bin/daemon -> bin/daemon-no-fhs -> lib/daemon
bin/daemonded -> bin/daemonded-no-fhs ->lib/daemonded
bin/daemon-tty -> bin/daemon-tty-no-fhs -> lib/daemon-tty
```

Hopefully it is more clear. I'm not sure if things such as daemon-tty-no-fhs belong in bin/ though.
