From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Fri, 06 Oct 2023 04:37:24 +0000
Message-ID: <259216.c1749971883@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#issuecomment-1749971883
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question about how turning the CEF root into another derivation is supposed to help with patchelfing? obs seems to need libcef during buildtime if browser support is enabled (libcef.so too from what I checked)

I meant to create a `runCommand` that does the symlinking straight into its `$out`, then to pass that to the `-DCEF_ROOT_DIR=` option. Then it'll be available at build-time but won't get touched by the `autoPatchelfHook`. However, this might not even be necessary, because of:

> and it's copying it to output later.

I'd missed this one. We could patch the CMakeLists to symlink into the output instead— that way, we completely avoid vendoring anything, either at build-time or runtime. I think [here](https://github.com/obsproject/obs-studio/blob/5dde70ccfffd67e6115ae6a4a02e006ad91f94f7/cmake/Modules/ObsHelpers.cmake#L200-L223) is the place to change.
