From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Thu, 30 Mar 2023 15:11:34 +0000
Message-ID: <218859.c1490479727@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1490479727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that `libnvcuvid.so` comes with the driver (`nvidia_x11`), I didn't expect that. @Dulanjala007 great! The reason it worked for you is that `libnvcuvid.so` comes with the nvidia driver (`nvidia_x11`) which is deployed by NixOS impurely at that path

I see we have a broken derivation `nixpkgs#nvidia-video-sdk` (which currently fails at `fetchurl`), and it probably should refer to the samples
