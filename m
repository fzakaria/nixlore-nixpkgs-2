From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 07 Dec 2023 19:41:05 +0000
Message-ID: <256324.rc1419523855@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1419523855
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh

As we've noticed in the matrix chat, an autopatchelf change very likely is something that has to go through staging. What we could do now is either revert the `env` hack, _or_ reimplement this very same logic in the generic-builders! Specifically, we can hook into preFixup, read the json, and populate the variables expected by the autoPatchelfHook.

The actual autoPatchelfHook change would just go into its own PR and we'll still merge into master
