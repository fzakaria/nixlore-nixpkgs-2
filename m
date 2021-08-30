From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 14:14:52 +0000
Message-ID: <136101.rc698525452@nixpkgs.nixlore.dev>
In-Reply-To: <136101.rc698355975@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.rc698355975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r698525452
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -0,0 +1,273 @@
> [...]
> +    url =
> +      "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> +    free = false;
> +  };
> +  version = "0.5.7";
> +  rev = "v0.5.7";
> +  sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> +  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";

Rechecked with `nixpkgs-review` on latest revision of nixpkgs. I had no problems.

About execution of the binaries: I checked execution of them on my machines and in the GNOME VM, so this may be related to bugs in Oni2 itself. I would be truly grateful if you:
- Checked for presence of `onivim2-crash.log` in your directory. Usually, Oni2 writes there in case of crash.
- Attempted to run binaries in `nix-shell --pure -p`. Some environmental variables you currently have may cause crash. I know for sure that unsupported `LANG` causes silent crash, so I had to manually unset it through wrapper.
 - If binaries work fine in pure environment, can you please dump a censored version of your environment variables?
