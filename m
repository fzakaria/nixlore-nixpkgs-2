From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 08:27:55 +0000
Message-ID: <173937.rc879162044@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878837080@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878837080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r879162044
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

Well you can use `openvpn3 config-manage --config XXX --dns-setup-disabled true` to avoid having this override. 
I agree with the fact that it may break things for people (and thus not having it by default). But I would prefer documenting it so that it doesn't come as a surprise for users :).
