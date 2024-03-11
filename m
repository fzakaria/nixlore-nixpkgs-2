From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.full: unlink qmake6
Date: Mon, 11 Mar 2024 18:28:17 +0000
Message-ID: <239973.c1989164342@nixpkgs.nixlore.dev>
In-Reply-To: <239973@nixpkgs.nixlore.dev>
References: <239973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239973#issuecomment-1989164342
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that `qmake6` doesn't work when called via symlink, which basically results in the following:

- Before this PR, `${qt6.full}/bin/qmake6` is a symlink to `${qt6.qtbase}/bin/qmake6`: not OK.
- After this PR, `${qt6.full}/bin/qmake6` is a real file: OK.
- For your question, `${qt6.qtbase}/bin/qmake6` is a real file: OK. There's nothing to fix.

However, if you combine `qt6.qtbase` and `qt6.qtdeclarative`, you have to do the check yourself.
