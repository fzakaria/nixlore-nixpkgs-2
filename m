From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper fails with `innerError Error: Cannot find module '../build/Debug/pty.node'`
Date: Sun, 23 Apr 2023 19:51:30 +0000
Message-ID: <227872.c1519142496@nixpkgs.nixlore.dev>
In-Reply-To: <227872@nixpkgs.nixlore.dev>
References: <227872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227872#issuecomment-1519142496
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh so the issue actually is with `Release/pty.node`, and that debug is just a fallback:

https://github.com/microsoft/node-pty/blob/7217b42f1189cc9969f0633348850f9d61eb1bd1/src/unixTerminal.ts#L15-L27
