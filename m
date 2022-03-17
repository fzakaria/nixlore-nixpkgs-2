From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Thu, 17 Mar 2022 22:59:41 +0000
Message-ID: <109133.c1071749171@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-1071749171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just verified what Alyssa said in https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-759349258. I also checked `browser/app/profile/firefox.js` in the mozilla-central repository which contains the following logic:

- Enabling `browser.eme.ui.enabled` is what shows you the DRM nag bar.

```
#if defined(MOZ_WIDEVINE_EME)
  pref("browser.eme.ui.enabled", true);
#else
  pref("browser.eme.ui.enabled", false);
#endif
```

The nagbar itself enables `browser.eme.enabled`.

- For widevine usage on Netflix creating the following settings was sufficient:

```
#ifdef MOZ_WIDEVINE_EME
  pref("media.gmp-widevinecdm.visible", true);
  pref("media.gmp-widevinecdm.enabled", true);
#endif
```

I think we can write a sufficiently clear release notes entry from these infos and I might do it if @alyssais isn't interested in this change anymore.
