From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 14:42:14 +0000
Message-ID: <243448.c2102801424@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102801424
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlafyDev I guess you can then patch this [build script](https://github.com/flutter/flutter/blob/a5e0c2ffe75bd0b77054f5d2568475685cafabf1/packages/flutter_tools/lib/src/build_system/targets/ios.dart#L685-L720) to ```chmod``` that Flutter file before signing it, but to me this approach seems unsustainable.

I think the correct approach is to get the cache out of the store, like @dvtkrlbs proposed. However there is a bunch of issues already open for this:
https://github.com/flutter/flutter/issues/105257
https://github.com/flutter/flutter/issues/130580
https://github.com/flutter/flutter/issues/59430

And no progress was made so far...
