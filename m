From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: init at 0.8.1
Date: Sun, 20 Sep 2020 13:12:48 +0000
Message-ID: <98306.c695785808@nixpkgs.nixlore.dev>
In-Reply-To: <98306@nixpkgs.nixlore.dev>
References: <98306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98306#issuecomment-695785808
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Circular dependencies means that for some reason, the dev output depends on on the bin output, so when you install the lib you *have* to install the tools as well. Either this makes sense, and then there is no reason to make the derivation multiple output, or this means that some files must be moved from $dev to $bin in postInstall for example.
