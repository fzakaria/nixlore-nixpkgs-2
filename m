From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Sun, 10 Apr 2022 07:15:37 +0000
Message-ID: <167994.c1094202870@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1094202870
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential solution might be:
* patch `cryptsetup` with fixed location for libraries (`/lib/cryptsetup`)
* link `${systemd}/lib/cryptsetup` to `/lib/cryptsetup`

Or maybe creating a module that links required libraries 🤔 + instantiate `cryptsetup` for external plugins support?
