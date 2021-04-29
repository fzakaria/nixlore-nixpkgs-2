From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: 3.10.2 -> 3.10.6
Date: Thu, 29 Apr 2021 20:03:15 +0000
Message-ID: <119668.c829558910@nixpkgs.nixlore.dev>
In-Reply-To: <119668@nixpkgs.nixlore.dev>
References: <119668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119668#issuecomment-829558910
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in GDB reveals that the program aborts in `QMessageLogger::fatal` with this error message (which is not printed for some reason):

    This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

I tried adding `qt5.wrapQtAppsHook` to `nativeBuildInputs` and removing `dontWrapQtApps = true`. That seems to fix the problem. Perhaps `dontWrapQtApps = true` is not needed anymore since some release after .2?
