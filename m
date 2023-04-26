From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross bootstrap stdenvs: fix build
Date: Wed, 26 Apr 2023 01:09:33 +0000
Message-ID: <228130.r1400982157@nixpkgs.nixlore.dev>
In-Reply-To: <228130@nixpkgs.nixlore.dev>
References: <228130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228130#pullrequestreview-1400982157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix the subject line to follow the commit message format.  Otherwise @zowoq will give me grief.

Please also put *something* in the commit message body about what was failing and why this fixes it.  You can copy and paste the build failure from here: https://hydra.nixos.org/build/215849262/nixlog/32/tail if you like.

This was most likely broken by #209870 which switched from using statically-linked `libisl` to normal dynamically-linked `libisl`.  We should make sure we're putting the correct one into the bootstrapFiles.  I'm not sure this commit does that.  I will investigate more closely but don't have time to do that today.
