From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sun, 22 May 2022 10:28:51 +0000
Message-ID: <173937.rc878837080@nixpkgs.nixlore.dev>
In-Reply-To: <173937@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r878837080
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +  cfg = config.services.openvpn3;
> +in
> +{
> +  ###### interface
> +
> +  options.services.openvpn3.client = {

I've been using openvpn3 for a couple months now (based on the original PR package). It seems that openvpn3 is changing your DNS servers (via `/etc/resolv.conf` at runtime. I think it'd be a good default not to do that (if possible via a settings) for privacy reasons. 
Or *at least* document it.
