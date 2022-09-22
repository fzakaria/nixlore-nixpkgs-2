From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Thu, 22 Sep 2022 20:25:54 +0000
Message-ID: <189676.rc978055060@nixpkgs.nixlore.dev>
In-Reply-To: <189676.rc978048647@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.rc978048647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r978055060
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch b/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch
> @@ -0,0 +1,50 @@
> [...]
> +default library search path. This approach is not accepted upstream [3]
> +due to security concerns, but the potential attack vectors require
> +root access and they are sufficiently addressed:
> +
> +- cryptsetup could be used as a setuid binary (not used in NixOS).
> +  In this case, LD_LIBRARY_PATH is ignored because of secure-execution
> +  mode.
> +- cryptsetup running as root could lead to a malicious token handler

Assuming that you mistook it for a deletion (-), this is part of the commit message and not the diff. Let me change it to `*` so it looks better in GitHub.
