From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.vulkan_beta: 450.56.11 -> 455.46.01
Date: Sun, 06 Dec 2020 09:26:05 +0000
Message-ID: <104455.rc536997115@nixpkgs.nixlore.dev>
In-Reply-To: <104455.rc536929051@nixpkgs.nixlore.dev>
References: <104455@nixpkgs.nixlore.dev> <104455.rc536929051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104455#discussion_r536997115
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -33,14 +33,17 @@ rec {
> [...]
> +    persistencedVersion = "455.45.01";
> +    settingsVersion = "455.45.01";
> +    sha256_64bit = "05y4scg62mrhjnj2c8689m5hdyzqnx5p8vqvdqvv76zy970723l7";
> +    settingsSha256 = "09v86y2c8xas9ql0bqr7vrjxx3if6javccwjzyly11dzffm02h7g";
> +    persistencedSha256 = "13s4b73il0lq2hs81q03176n16mng737bfsp3bxnxgnrv3whrayz";
> +    url =
> +      let versionNoDots = lib.concatStrings (lib.splitString "." version);
> +      in "https://developer.nvidia.com/vulkan-beta-${versionNoDots}-linux";

But it's nothing to do with `concatStrings` specifically. It's about making a computation clearer by giving a name to an intermediate stage.

I don't consider this important enough to warrant further argument, so will make the change if you say you insist.
