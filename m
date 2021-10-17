From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Sun, 17 Oct 2021 18:07:15 +0000
Message-ID: <142015.c945169109@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-945169109
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a chat on Matrix.

This change alone is inadequate since this conflict represents a **huge** change with how upstream Linux wants to handle framebuffers.

Context:

 - https://lore.kernel.org/all/20210430105840.30515-1-tzimmermann@suse.de/
 - https://github.com/torvalds/linux/blame/d999ade1cc86cd2951d41c11ea769cb4452c8811/drivers/gpu/drm/tiny/Kconfig#L54-L68
 - https://github.com/torvalds/linux/blob/master/drivers/firmware/Kconfig#L224-L249

With 5.14 alone, `simplefb` is the only driver being left behind with this change.

Starting with 5.15, `efifb` and `vesafb` will share this common implementation.

We have two way forwards:

 - Being conservative and not using `DRM_SIMPLEDRM` at all, or at least until judged correct.
 - Jump feet first into the future and start using `DRM_SIMPLEDRM=y` as a replacement ASAP, and use `SYSFB_SIMPLEFB` with 5.15+.

I would advocate with following what upstream does here. Though note that we'd need to unconditionally enable those options with `=y` on all platforms (when the option is available). Reading from the cover letter of the change it's likely to be a desirable change all the way.
