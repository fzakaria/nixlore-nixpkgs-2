From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: add platforms.linux to meta.platforms
Date: Mon, 03 Oct 2022 01:33:11 +0000
Message-ID: <194135.c1264815647@nixpkgs.nixlore.dev>
In-Reply-To: <194135@nixpkgs.nixlore.dev>
References: <194135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194135#issuecomment-1264815647
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The change looks okay, just want to ask do you use this package? This package is really not lucky and was broke by at least three Vala updates (6b7a314be64fa1429775bc92ae1792bb613f7a9f, 32daca577ff8fb90dee238b3ff3073852413d55b, bde65d2eea592dc1860347e5df74127e262e7844) and it is broke by Vala updates again (in the GNOME 43 PR), the error is the same as bde65d2eea592dc1860347e5df74127e262e7844 so likely because some changes are now backported to Vala [0.48](https://gitlab.gnome.org/GNOME/vala/-/compare/0.48.24...0.48.25) and [0.54](https://gitlab.gnome.org/GNOME/vala/-/compare/0.54.8...0.54.9) and pinning Vala no longer works ([log](https://hydra.nixos.org/build/191891708/nixlog/2)) and we will probably mark it as broken very soon (85d5df55cb9c16ac66866024353b067441b7452e) instead of applying more unofficial patches if nobody use it since the upstream was archived.
