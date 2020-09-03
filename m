From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: Stop using versioned config dirs
Date: Thu, 03 Sep 2020 06:54:05 +0000
Message-ID: <95358.c686293944@nixpkgs.nixlore.dev>
In-Reply-To: <95358@nixpkgs.nixlore.dev>
References: <95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95358#issuecomment-686293944
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versioned config was introduced in https://github.com/NixOS/nixpkgs/commit/0927405a371292e9abddb2365540e46e2f1cc2c7 and https://github.com/NixOS/nixpkgs/commit/c0e2aceef46033e43ab8b4f6aa0b36b25ba35f3d (https://github.com/NixOS/nixpkgs/pull/4410) to resolve https://github.com/NixOS/nixpkgs/issues/2050, there were also some issues with `xml:space` https://github.com/NixOS/nixpkgs/commit/b16994f7ce49ac1793837879f8e3ddc63c976a5f

Looking at the changes in https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-58927000 it was really just minor relaxation of the schema. The unknown elements would already be skipped with a warning and the patch I sent upstream changes the unknown attributes severity to warning as well (and they were already ignored previously). For that reason backwards compatibility should not be an issue – the configs will continue to be parsed unless they change the format drastically, which is pretty unlikely with the upstream development pace. Forwards compatibility should not be an issue for the same reason.

Outside of NixOS, we would use the unversioned config in either case so nothing changes there.
