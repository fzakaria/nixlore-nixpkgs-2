From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sun, 22 May 2022 17:09:52 +0000
Message-ID: <173937.rc878900122@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc878837080@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc878837080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r878900122
X-GitHub-Login: KFearsoff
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

In my experience, a lot of VPNs override the default DNS server, and I think it's a common practice. At least, I had the same problem when connecting to the company's VPNs quite a few times. I think it's an intentional feature; furthermore, I think disabling it is impossible, and even if it was, it would break a lot of things.

The solution I see is improving the documentation. If you are connecting via Network Manager, there's a pretty simple solution: you can change the DNS backend to `systemd-resolved`, and it will enable conditional DNS. Most people want that, I suppose. 

That's, however, out of the scope of this PR. I would love to see discussion about the issue, though!
