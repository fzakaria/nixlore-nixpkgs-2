From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 17:01:47 +0000
Message-ID: <108923.rc554594621@nixpkgs.nixlore.dev>
In-Reply-To: <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554594621
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -277,16 +281,15 @@ let
> [...]
>  
>      removeRulesCC = false;
> +    # Without this Bazel complaints about sandbox violations.
> +    dontAddBazelOpts = true;
>  
>      fetchAttrs = {
> -      # So that checksums don't depend on these.
> -      TF_SYSTEM_LIBS = null;

Why was this removed? I recall having issues trying to remove this in the past working on the ROCm TensorFlow derivation, but don't remember what those issues were. It might just be here to prevent changes to inputs into this derivation from changing these checksums.
