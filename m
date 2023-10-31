From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 06:04:23 +0000
Message-ID: <242359.c1786505436@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1786505436
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh oh this is a big rebuild now :grimacing: 

@PJungkamp I think runtimeInputs is what we need for media sdk to be able to dispatch to onevpl depending on the hardware it detects. [Based on this](https://github.com/Intel-Media-SDK/MediaSDK#media-sdk-support-matrix), I think this environment variable can be used to force the newer api if needed:

```nix
environment.sessionVariables.INTEL_MEDIA_RUNTIME = "ONEVPL";
```
