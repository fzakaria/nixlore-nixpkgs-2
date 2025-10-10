From: "matthew-salerno" <matthew-salerno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Fri, 10 Oct 2025 01:57:17 +0000
Message-ID: <217119.c3388020260@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-3388020260
X-GitHub-Login: matthew-salerno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For SteamVR specifically, as an alternative workaround to patching amdgpu, you can strip the setcap protections from the bwrap binary used for launching steam, and also replacing steam's own bwrap binary with a symlink to this modified bwrap. 

This might work, but I wasn't able to reproduce. The main issue was it kept using a third (actually one of many potential) version of bwrap in `~/.local/share/Steam/steamrt64/steam-runtime-steamrt/`. Trying to change that version would trigger a verification step to fail and steam would download a brand new unpatched bubblewrap and proceed to enter a crash loop trying to use it with `--cap-add ALL`.
