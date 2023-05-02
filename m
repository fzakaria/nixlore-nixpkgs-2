From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Tue, 02 May 2023 15:20:16 +0000
Message-ID: <229361.r1409340958@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#pullrequestreview-1409340958
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even if you want to support running without kvm, please do not change `pkgs.qemu_kvm` to `pkgs.qemu`. This will bloat the closure size as the `qemu` package includes emulators for all targets, while the `qemu_kvm` package only includes an emulator for the hostPlatform and _does_ work without kvm despite its naming.
