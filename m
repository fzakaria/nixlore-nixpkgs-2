From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsyncd: convert module to an INI generator
Date: Thu, 27 Jan 2022 16:27:54 +0000
Message-ID: <95335.c1023409599@nixpkgs.nixlore.dev>
In-Reply-To: <95335@nixpkgs.nixlore.dev>
References: <95335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95335#issuecomment-1023409599
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the ini generator is incorrect: rsyncd.conf expects to have the global settings first outside of any `[section]`, but this generates a `[global]` section instead. This means that settings like the port or user are not taken into account by the daemon.
Given the way `formats.ini` works I don't think we can use it at all sadly.
