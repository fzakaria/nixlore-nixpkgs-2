From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Mon, 16 Oct 2023 10:53:08 +0000
Message-ID: <259855.rc1360479569@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1360479569
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +in stdenvNoCC.mkDerivation rec {
> +  pname = "xpipe";
> +  version = "1.6.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/xpipe-io/${pname}/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
> +    inherit sha256;
> +  };

```suggestion
  hash = {
    x86_64-linux = "sha256-VmJa0DqnFSzq4wJ+HchguDK4tMeKP/XaE2MidXfootM=";
    aarch64-linux = "sha256-LdXfhZK4n8HqN1u/rKIIZhFk7fREXbTuAzyvvhFR6Lo=";
  }.${system} or throwSystem;

  displayname = "XPipe";

in stdenvNoCC.mkDerivation rec {
  pname = "xpipe";
  version = "1.6.0";

  src = fetchzip {
    url = "https://github.com/xpipe-io/${pname}/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
    inherit hash;
  };
```
