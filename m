From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Wed, 28 Sep 2022 12:20:06 +0000
Message-ID: <192370.c1260821777@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1260821777
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxeaubrey I've fixed the double wrapper. I tried this previously but stopped after some environment variables were missing from the wrapper. After some further investigation, it is due to `makeWrapper` occurring in `installPhase` which is before the `gappsWrapperArgsHook` runs as part of `preFixupPhases`.
