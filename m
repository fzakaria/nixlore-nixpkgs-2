From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Sat, 24 Jun 2023 00:30:31 +0000
Message-ID: <239487.c1605186267@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1605186267
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not the maintainer for -qt (@4825764518 is), but I took a quick look at it nevertheless and it seems that `qttools` gets added to `QT_PLUGIN_PATH` in the `makeCWrapper` invocation for `$out/bin/qalculate-qt` even if it is moved to `nativeBuildInputs`. Unfortunately I don't know enough about the Qt ecosystem to tell why this is the case.
