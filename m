From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Sun, 07 May 2023 16:37:39 +0000
Message-ID: <229767.c1537487720@nixpkgs.nixlore.dev>
In-Reply-To: <229767@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#issuecomment-1537487720
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao, @ElvishJerricco,

There is now an installer test for this. Since Stratis can be used without encryption, Plymouth is actually not strictly required, so I've decided to remove the Plymouth requirement. And since the `nixos-generate-config` script generates device names like `/dev/disk/by-uuid/2862e89f-b2d6-4a4b-83d4-61c4a5aecc3c` rather than `/dev/stratis/foo/bar` and that works just as well, I've decided to remove that assertion too.
