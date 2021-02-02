From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:52:11 +0000
Message-ID: <100655.c771975726@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771975726
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can add it yourself, and after expat it still doesn't work, do this:

1. Generate the log file like before:
2. Search it for `DRI drivers`, it should say `Capturing loadable module:` one or two lines below;
3. Follow capsule-capture-libs path until it says something like `Some of the dependencies for [...] have not been found, ignoring`;
4. Above that, it should say `examining (lib)`;
5. Add the package that contains `(lib)` to the steam expression.

This is the process I just followed. It would speed things up if you could find the missing libraries without having to send a log every time, so I described it for making things easier.
