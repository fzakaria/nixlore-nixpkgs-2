From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 20 Mar 2023 21:16:36 +0000
Message-ID: <221862.rc1142686020@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1142686020
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      url = "https://github.com/${owner}/${pname}/releases/download/v1.103.0/Linux.${pname}-${version}.tar.gz";
> +      hash = "sha256-O+mekV2h3mxRPYpIrpoPHQyRDuXgl+En8n8u2yBG8TQ=";
> +    };
> +    aarch64-linux = fetchzip {
> +      url = "https://github.com/pulsar-edit/pulsar/releases/download/v1.103.0/ARM.Linux.pulsar-1.103.0-arm64.tar.gz";
> +      hash = "sha256-gajIHUJrjCogcJjJVSKz85/x9inuS9rEMYlLqcolUqg=";
> +    };
> +  };

I would prolly cut this down to just what differs between platforms.
```suggestion
  pname = "pulsar";
  version = "1.103.0";

  sourceDetails = {
    x86_64-linux = {
      tarname = "Linux.${pname}-${version}";
      hash = "sha256-O+mekV2h3mxRPYpIrpoPHQyRDuXgl+En8n8u2yBG8TQ=";
    };
    aarch64-linux = {
      tarname = "ARM.Linux.${pname}-${version}-arm64";
      hash = "sha256-gajIHUJrjCogcJjJVSKz85/x9inuS9rEMYlLqcolUqg=";
    };
  }.${stdenv.hostPlatform.system} or (throw "Don't know how to fetch pulsar src for ${stdenv.hostPlatform.system}!");
```

(The fallback `throw` there should fix the Darwin eval I think. If it doesn't, then you should add Darwin to `meta.badPlatforms` or `meta.broken`.)
