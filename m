From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 16:14:49 +0000
Message-ID: <161522.rc821828355@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821828355
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

> They should be included in the MoltenVK derivation but not in the package. If it was `moltenvk-patched` or something, I don't think anybody would object that.

Are there any precedents for that with other packages? I did a grep of nixpkgs but couldn’t find anything really. This patched MoltenVK is _only_ useful to DXVK. It should never be used for anything else.

> MoltenVK patches should go to MoltenVK but not enabled by default. Though it'd again make sense to simply use different trees if someone's maintaining patches there already. This way of providing patched versions would also make it easier to offer a dxvk-async package.

Are there best practices for providing packages that offer variants or require patched dependencies to work? I know `vscode-lldb` does the same as I’m doing here with DXVK (except it uses `overrideAttrs` to replace the `src` completely rather than apply patches). Are there others?
