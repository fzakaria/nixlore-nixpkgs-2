From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Wed, 16 Nov 2022 14:29:42 +0000
Message-ID: <201027.c1317111663@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1317111663
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a new feature. Let me know if it's beyond the scope of this PR, but I think it's relevant enough.

Tools like the IntelliJ Flutter plugin require a complete Flutter SDK directory, and use the `flutter` binary inside it. In order to get these tools to use the wrapped copy of Flutter, this new derivation symlinks the unwrapped SDK, overwriting any relevant unwrapped files with their wrapped counterparts. The output directory in the Nix store serves as a usable Flutter SDK directory.
