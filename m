From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Thu, 12 Oct 2023 03:36:32 +0000
Message-ID: <242453.r1672972055@nixpkgs.nixlore.dev>
In-Reply-To: <242453@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#pullrequestreview-1672972055
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation looks mostly fine, but there is one concern: now that the whole `/etc/iproute2` directory is a symlink to a read-only store path, users are no longer able to add extra files to this directory, e.g. under `/etc/iproute2/rt_protos.d` (see https://github.com/iproute2/iproute2/tree/main/etc/iproute2/rt_protos.d). Can we keep the original implementation of linking individual files, only to replace `rt_tables` with a derivation.
