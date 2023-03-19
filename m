From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap: add writeback device parameter.
Date: Sun, 19 Mar 2023 15:44:35 +0000
Message-ID: <222032.c1475298151@nixpkgs.nixlore.dev>
In-Reply-To: <222032@nixpkgs.nixlore.dev>
References: <222032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222032#issuecomment-1475298151
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current zram module is implemented by retrofitting the old interface for our own set of bash scripts onto zram-generator, thus it's only possible to create multiple zram devices of identical configurations. However it should be illegal to share a single backing device among multiple zram devices, leaving us two choices in implementing this:

1. only allow creating a single zram device when backing device is set
2. rework the module to expose the full features of zram-generator

What's your opinion?
