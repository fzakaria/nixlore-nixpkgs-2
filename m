From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: add build options
Date: Thu, 25 Nov 2021 20:29:24 +0000
Message-ID: <147190.c979456828@nixpkgs.nixlore.dev>
In-Reply-To: <147190@nixpkgs.nixlore.dev>
References: <147190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147190#issuecomment-979456828
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies about answering the questions a bit later than code review, I got busy the other day.

> I'm not sure if all of these options should be true by default. Should I respect Citra's CMakeLists.txt defaults or the more stuff is true the better?

I'd say the more stuff the better. Closure size isn't massively effected, so having CI build this with support for as much stuff as possible makes sense to me.

> I changed one option name. It's technically a breaking change, but I doubt that anyone overrode that option.

I think that should be fine, as you said it probably won't affect anyone.

> That assert maybe is overkill, if one simply has both options true the only effect is that FDK won't be enabled.

IMO can't hurt to have it, it can potentially save a fair bit of debugging.

> I didn't put any option for ENABLE_QT_TRANSLATION.

Why not?

> Is libusb being devendored if it's just being put in buildInputs?

Yes! See https://github.com/citra-emu/citra/blob/324e88d6e08ab8bc95671e6ba8011fc8812ac2c9/CMakeLists.txt#L205.
