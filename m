From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamermm: fix build against glib 2.68
Date: Sat, 24 Sep 2022 13:45:11 +0000
Message-ID: <192769.rc979247833@nixpkgs.nixlore.dev>
In-Reply-To: <192769.patch.84f8194038f8@nixpkgs.nixlore.dev>
References: <192769@nixpkgs.nixlore.dev> <192769.patch.84f8194038f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192769#discussion_r979247833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -10,9 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    glibmm
> +    gst_all_1.gst-plugins-base
> +  ];
> +
> +  patches = [

Would be nice to keep it next to `src` as is [conventional](https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887), otherwise it is easy to miss.
