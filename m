From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 24 May 2022 07:38:33 +0000
Message-ID: <158486.c1135519529@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1135519529
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
Given that
1.  the absolute path of the configuration directory needs to be given at build time, and that
2.  `apptainer.conf` must be owned by root,

to change the content of `apptainer.conf`, one would either
1.  use a nixos module and rebuild with configuration directory set to `/etc/apptainer`, or
2.  rebuild singularity/apptainer everytime with new configuration.
