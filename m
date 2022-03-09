From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Wed, 09 Mar 2022 16:17:19 +0000
Message-ID: <161522.rc822831523@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671079@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r822831523
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-dxvk-compat.patch b/pkgs/misc/dxvk/darwin-dxvk-compat.patch
> @@ -0,0 +1,35 @@
> +Source: https://github.com/marzent/dxvk/commit/65247afe2de5dd6b555b8fdd46dddcdc6325e1d6

I think it would be surprising if someone beat me to the punch, but that’s fair.

I’e made some changes that I’ll push when DXVK releases a new version.

* I separated the sync logic into its own patch and conditionally apply it. I tried to do this in a way that is robust to upstream changes.
* I retained one upstream source and the patch, but I set it up such that it should be easy to allow Darwin to diverge and use an older version if the patches don’t work on the latest one.

As for the MoltenVK issue, I’m still not really sure. The approach I’m considering is to `passthru` the patch and leave it to DXVK to apply it. It’s still not pretty, but it makes it clear to the user what they’re doing. No one should ever used the patched MoltenVK except with DXVK.
