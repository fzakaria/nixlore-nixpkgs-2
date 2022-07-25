From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Mon, 25 Jul 2022 13:06:32 +0000
Message-ID: <182015.rc928862455@nixpkgs.nixlore.dev>
In-Reply-To: <182015.patch.1afba370b9e3@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.patch.1afba370b9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r928862455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  makeFlags = [
> +    "CXX=cc"
> +    "BUILD_DIR=."
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p -- "$out/lib/lv2"
> +    mv -- "$pname".lv2 "$out/lib/lv2"

```suggestion
    mkdir -p "$out/lib/lv2"
    mv midi-trigger.lv2 "$out/lib/lv2"
```
