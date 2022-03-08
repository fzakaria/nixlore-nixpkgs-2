From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 15:36:26 +0000
Message-ID: <161522.rc821787607@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821787607
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

They should be included in the MoltenVK derivation but not in the package. If it was `moltenvk-patched` or something, I don't think anybody would object that.

MoltenVK patches should go to MoltenVK but not enabled by default. Though it'd again make sense to simply use different trees if someone's maintaining patches there already. This way of providing patched versions would also make it easier to offer a dxvk-async package.
