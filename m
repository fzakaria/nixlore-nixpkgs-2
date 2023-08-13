From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Sun, 13 Aug 2023 06:52:44 +0000
Message-ID: <248439.c1676254733@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1676254733
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it would not be a Mesa issue is apparently if my compositor was built against Mesa 23.1.3 and every other program was built against Mesa 23.1.4. This is what I get for using flakes I guess. The solution was `inputs.hyprland.inputs.nixpkgs.follows = "nixpkgs";` to make sure the compositor is built against the same version of Mesa as everything else.
