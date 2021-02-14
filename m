From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pritunl-ssh: init at 1.0.1674.4
Date: Sun, 14 Feb 2021 17:32:34 +0000
Message-ID: <113112.rc575839544@nixpkgs.nixlore.dev>
In-Reply-To: <113112.rc575823006@nixpkgs.nixlore.dev>
References: <113112@nixpkgs.nixlore.dev> <113112.rc575823006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113112#discussion_r575839544
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-ssh/default.nix b/pkgs/tools/networking/pritunl-ssh/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pritunl";
> +    repo = "pritunl-zero-client";
> +    rev = "1.0.1674.4";
> +    sha256 = "07z60lipbwm0p7s2bxcij21jid8w4nyh6xk2qq5qdm4acq4k1i88";
> +  };
> +
> +  patchPhase = ''

I am not sure if I am getting this wrong, or maybe it seems to not be working for me for some reason.

I've tried adding `patchShebangs ssh_client.py` to the `patchPhase`, and that seems to not be working (i.e. does not output anything during the `nix-build`). I've also tried replacing `patchPhase` with `postPatch`, containing:
```
  postPatch = ''
    patchShebangs ssh_client.py
    patchShebangs ssh_host_client.py
  '';
```

which at least outputs the following during the `nix-build`:

```
...
patching script interpreter paths in ssh_client.py
patching script interpreter paths in ssh_host_client.py
...
```

But when I check the binary in `result/bin`, it still has `#!/usr/bin/env python3` at the top.

Am I doing something wrong?
