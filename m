From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Sun, 09 Jul 2023 16:23:19 +0000
Message-ID: <241247.rc1257509078@nixpkgs.nixlore.dev>
In-Reply-To: <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1257509078
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/flood-for-transmission/default.nix b/pkgs/applications/networking/p2p/flood-for-transmission/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, commonPaths ? [ ]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "flood-for-transmission";
> +  version = "2023-04-18T18-03-53";
> +
> +  src = fetchzip {

I'm new to nixpkgs maintenance, but I see more commonly fetchFromGithub:

```nix
  src = fetchFromGitHub {
    owner = "johnam10";
    repo = pname;
    rev = version;
    sha256 = "sha256-alsHOTF8EEF7iUNHvLC21V3VRVoYQSs78g2r7YGTDeQ=";
  };
```
