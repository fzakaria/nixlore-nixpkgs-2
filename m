From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium uses Widevine despite having BSD-3 license
Date: Wed, 17 Mar 2021 23:21:09 +0000
Message-ID: <115275.c801504533@nixpkgs.nixlore.dev>
In-Reply-To: <115275@nixpkgs.nixlore.dev>
References: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275#issuecomment-801504533
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've submitted this to upstream: https://bugs.chromium.org/p/chromium/issues/detail?id=1187154
> Let's see what happens.

>> If you set enable_widevine you need a license to distribute it. See https://source.chromium.org/chromium/chromium/src/+/master:third_party/widevine/LICENSE

>> Over to the encrypted media folks to comment, but this sounds like WAI.

Does Nix have a Widevine license?

If Nix does not, and Google is unwilling to change how Chromium and Widevine are licensed together, the best course of action IMO would be to disable it in Nix's binaries (ie. if enableWidevine is false, enable_widevine is unset. If enableWidevine is true, enable_widevine is set and license is changed to unfree.)

I understand that building Chromium is not something the average person can do on their toaster, but I don't think the group of people that need Widevine and are unwilling to use the official proprietary Chrome binaries is very large.
