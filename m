From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Wed, 10 Nov 2021 06:09:41 +0000
Message-ID: <130652.c964817147@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#issuecomment-964817147
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I spent a while trying to get this to work with security wrappers including stracing the helper, and reviewing the kernel code. In the end, I couldn't get the keyctl stuff working correctly.

It seemed the helper was using a "[special keyring id](https://man.archlinux.org/man/request_key.2)" to resolve the user's keyring id, then trying to open it by the resolved id, and failed because the effective uid didn't match. If instead it opened the keyring using the special keyring id itself, it would progress farther.
