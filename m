From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 19:01:31 +0000
Message-ID: <173937.rc888291296@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888158869@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888158869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888291296
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, wrapPython
> +}:
> +
> +let
> +  # Original repository has three submodules: openvpn3-core, asio and
> +  # googletests.It's a huge pain, so we fetch openvpn3-core by hand
> +  # and use the existing derivation for googletests. asio just works,
> +  # apparently.

 > Whats with https://gitlab.com/openvpn/ovpn-dco.git ?

It's a kernel module that increases performance. At least, it appears so.
`openvpn3-linux` seems to be compiled with `ovpn-dco` support by default. I don't think it's good to enable the kernel module by default though, seeing as it's pretty experimental.
