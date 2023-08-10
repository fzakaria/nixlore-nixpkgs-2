From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Thu, 10 Aug 2023 08:40:57 +0000
Message-ID: <248200.c1672805807@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1672805807
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general when you are not loading bundled/vendor libraries, then all the libraries ideally should be loaded from the system (especially if they are related) otherwise you run into problems.

Try doing what you did in `postInstall` but also for `libEGL.so` which is provided by the `libGL` package. I think `libGL` also provides `libGLESv2.so` for that matter.
