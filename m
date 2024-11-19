From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 19 Nov 2024 00:55:29 +0000
Message-ID: <188086.c2484484148@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2484484148
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where to source extensions from
> signed crx

In case of NoScript the only sensible option seems to be to "build" it (zip it?) from source, which is also the sane default...

AFAIU `ExtensionInstallForcelist` only works with the crx's, although I see that `~/.config/chromium/Default/Preferences` json features the `extensions.<id>.path` attribute, which points directly at the unpacked extension's directory. I wish we could somehow "install" unpacked extensions using policies. This would've let us skip the pointless signing exercises and eliminate the need of going online only to install extensions...
