From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Mon, 17 Jul 2023 12:44:12 +0000
Message-ID: <243298.c1638062498@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1638062498
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wanted to note there are the following things in `$out`. These don’t look related or required by musescore. If not, can they removed from `$out`?

Defninitly, these are not darwin specific. I removed them.

> There’s no `$out/bin/mscore`. It only creates the app bundle. If you also want `$out/bin/mscore`, you’ll need to symlink `$out/applications/mscore.app/Contents/MacOS/mscore` to `$out/bin/mscore`.

OK good, I created that symlink.

> I assume such a patch would need to make copying the QML files conditional (e.g., on `MUE_USE_SYSTEM_QML`) because upstream probably wants to continue to embed them along with the Qt frameworks.

Yes I agree. I opened an issue there: https://github.com/musescore/MuseScore/issues/18665 .

Other then that, I squashed all the darwin related changes to 1 commit, and I'm pretty sure it should work. Thanks once more @reckenrode for all the help.
