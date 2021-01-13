From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Wed, 13 Jan 2021 10:14:55 +0000
Message-ID: <109133.c759349258@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-759349258
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look through the Firefox source code, and the only change this option makes is whether the following options are enabled by default:

```
browser.eme.ui.enabled
media.gmp-widevinecdm.visible
media.gmp-widevinecdm.enabled
```

So it doesn’t actually leave out support for anything.  I assume this means that if a user had previously enabled DRM, updating Firefox to one built with drmSupport set to false wouldn’t suddenly disable it for them.  On the other hand, it would also remove the UI that would allow them to turn it off.

I wonder if there might be a middle ground here — what if we make drmSupport mean “does Firefox prompt the user to install Widevine?”.  We could then leave the checkbox in about:preferences enabled, but disable the prompt when a website tries to use DRM.  That way, we wouldn’t be artificially complicating enabling DRM for a user that wants to succumb to it, but Firefox wouldn’t be going out of its way to tell them to do it either.
