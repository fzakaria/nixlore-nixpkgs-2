From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 4.6.5 -> 4.7.1
Date: Mon, 03 Apr 2023 17:46:57 +0000
Message-ID: <222129.c1494731292@nixpkgs.nixlore.dev>
In-Reply-To: <222129@nixpkgs.nixlore.dev>
References: <222129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222129#issuecomment-1494731292
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version (`v4.6.5`) crashes (`SIGSEGV` in a `__memmove_avx_unaligned_erms` called from `Calls::Panel::Incoming::RendererGL::paint`) whenever a Wayland user receives video/screencast in a video call.

I can confirm this PR fixes it.

> Or we can override glibmm only for tdesktop.

I would be glad. One could add a commit to the `gnome` branch, reverting this override, as soon as this PR hits master/staging-next.
